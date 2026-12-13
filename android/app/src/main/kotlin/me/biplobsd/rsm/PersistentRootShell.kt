package me.biplobsd.rsm

import android.util.Log
import java.io.BufferedReader
import java.io.InputStreamReader
import java.io.OutputStreamWriter
import java.util.UUID
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.locks.ReentrantLock
import kotlin.concurrent.withLock

object PersistentRootShell {
    private var process: Process? = null
    private var writer: OutputStreamWriter? = null
    private var reader: BufferedReader? = null
    private val lock = ReentrantLock()
    private val pending = ConcurrentHashMap<String, StringBuilder>()
    private val results = ConcurrentHashMap<String, ShellResult>()
    private val exits = ConcurrentHashMap<String, Int>()
    private var readerThread: Thread? = null
    private var running = false

    fun ensureStarted(): Boolean = lock.withLock {
        if (running && process?.isAlive == true) return true
        try {
            process = Runtime.getRuntime().exec(arrayOf("su", "-c", "sh"))
            writer = OutputStreamWriter(process!!.outputStream)
            reader = BufferedReader(InputStreamReader(process!!.inputStream))
            running = true
            readerThread = Thread { readLoop() }.also { it.isDaemon = true; it.start() }
            Log.d("RSM", "PersistentRootShell started pid=${process?.pid()}")
            true
        } catch (e: Exception) {
            Log.e("RSM", "PersistentRootShell start failed", e)
            false
        }
    }

    private fun readLoop() {
        val buf = reader ?: return
        var currentId: String? = null
        while (running) {
            val line = try { buf.readLine() } catch (e: Exception) { null } ?: break
            when {
                line.startsWith("__RSM_BEGIN__") -> {
                    currentId = line.removePrefix("__RSM_BEGIN__").trim()
                    pending[currentId] = StringBuilder()
                }
                line.startsWith("__RSM_EXIT__") -> {
                    val id = currentId
                    val code = line.removePrefix("__RSM_EXIT__").trim().toIntOrNull() ?: 0
                    if (id != null) exits[id] = code
                }
                line.startsWith("__RSM_END__") -> {
                    val id = line.removePrefix("__RSM_END__").trim()
                    val sb = pending.remove(id)
                    if (sb != null) results[id] = ShellResult(exits.remove(id) ?: 0, sb.toString())
                    currentId = null
                }
                currentId != null -> pending[currentId]?.appendLine(line)
            }
        }
        running = false
    }

    fun execute(command: String, timeoutMs: Long = 15000): ShellResult {
        if (!ensureStarted()) return ShellResult(-1, "root shell not started")
        val id = UUID.randomUUID().toString()
        val w = writer ?: return ShellResult(-1, "writer null")
        try {
            w.write("echo __RSM_BEGIN__$id\n")
            w.write("( $command )\n")
            w.write("echo __RSM_EXIT__\$?\n")
            w.write("echo __RSM_END__$id\n")
            w.flush()
        } catch (e: Exception) {
            running = false
            return ShellResult(-1, "write failed: ${e.message}")
        }
        val deadline = System.currentTimeMillis() + timeoutMs
        while (System.currentTimeMillis() < deadline) {
            val r = results.remove(id)
            if (r != null) return r
            Thread.sleep(10)
        }
        return ShellResult(-1, "timeout")
    }

    fun executeMany(commands: List<String>, timeoutMs: Long = 60000): List<ShellResult> {
        if (commands.isEmpty()) return emptyList()
        if (!ensureStarted()) return commands.map { ShellResult(-1, "root shell not started") }
        val ids = commands.map { UUID.randomUUID().toString() }
        val w = writer ?: return commands.map { ShellResult(-1, "writer null") }
        try {
            commands.forEachIndexed { i, cmd ->
                w.write("echo __RSM_BEGIN__${ids[i]}\n")
                w.write("( $cmd )\n")
                w.write("echo __RSM_EXIT__\$?\n")
                w.write("echo __RSM_END__${ids[i]}\n")
            }
            w.flush()
        } catch (e: Exception) {
            running = false
            return commands.map { ShellResult(-1, "write failed: ${e.message}") }
        }
        val deadline = System.currentTimeMillis() + timeoutMs
        val out = MutableList(commands.size) { ShellResult(-1, "timeout") }
        var remaining = ids.size
        while (remaining > 0 && System.currentTimeMillis() < deadline) {
            ids.forEachIndexed { i, id ->
                if (out[i].exitCode == -1 && out[i].output == "timeout") {
                    val r = results.remove(id)
                    if (r != null) { out[i] = r; remaining-- }
                }
            }
            Thread.sleep(10)
        }
        return out
    }

    fun destroy() = lock.withLock {
        running = false
        try { writer?.write("exit\n"); writer?.flush() } catch (_: Exception) {}
        try { process?.destroy() } catch (_: Exception) {}
        process = null; writer = null; reader = null
    }
}
