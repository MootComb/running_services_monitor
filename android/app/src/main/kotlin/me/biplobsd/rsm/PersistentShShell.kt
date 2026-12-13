package me.biplobsd.rsm

import android.util.Log
import java.io.BufferedReader
import java.io.InputStreamReader
import java.io.OutputStreamWriter
import java.util.UUID
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.locks.ReentrantLock
import kotlin.concurrent.withLock

object PersistentShShell {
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
            process = Runtime.getRuntime().exec(arrayOf("sh"))
            writer = OutputStreamWriter(process!!.outputStream)
            reader = BufferedReader(InputStreamReader(process!!.inputStream))
            running = true
            readerThread = Thread { readLoop() }.also { it.isDaemon = true; it.start() }
            Log.d("RSM", "PersistentShShell started pid=${process?.pid()}")
            true
        } catch (e: Exception) {
            Log.e("RSM", "PersistentShShell start failed", e)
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
        if (!ensureStarted()) return ShellResult(-1, "sh shell not started")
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

    fun destroy() = lock.withLock {
        running = false
        try { writer?.write("exit\n"); writer?.flush() } catch (_: Exception) {}
        try { process?.destroy() } catch (_: Exception) {}
        process = null; writer = null; reader = null
    }
}
