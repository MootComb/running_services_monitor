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
    private val results = ConcurrentHashMap<String, String>()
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
            Log.d("RSM", "PersistentRootShell started")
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
            if (line.startsWith("__RSM_BEGIN__")) {
                currentId = line.removePrefix("__RSM_BEGIN__").trim()
                pending[currentId] = StringBuilder()
            } else if (line.startsWith("__RSM_END__")) {
                val id = line.removePrefix("__RSM_END__").trim()
                val sb = pending.remove(id)
                if (sb != null) results[id] = sb.toString()
            } else if (currentId != null) {
                pending[currentId]?.appendLine(line)
            }
        }
        running = false
    }

    fun execute(command: String, timeoutMs: Long = 15000): ShellResult {
        val start = System.currentTimeMillis()
        if (!ensureStarted()) {
            running = false
            if (!ensureStarted()) return ShellResult(-1, "root shell not started")
        }
        val id = UUID.randomUUID().toString()
        val w = writer ?: return ShellResult(-1, "writer null")
        try {
            w.write("echo __RSM_BEGIN__$id\n")
            w.write("$command\n")
            w.write("echo __RSM_END__$id\n")
            w.flush()
        } catch (e: Exception) {
            running = false
            return ShellResult(-1, "write failed: ${e.message}")
        }
        val deadline = System.currentTimeMillis() + timeoutMs
        while (System.currentTimeMillis() < deadline) {
            val r = results.remove(id)
            if (r != null) {
                Log.d("RSM", "exec cmd=${command.take(60)} len=${r.length} ms=${System.currentTimeMillis() - start}")
                return ShellResult(0, r)
            }
            Thread.sleep(20)
        }
        Log.w("RSM", "exec TIMEOUT cmd=${command.take(60)} ms=${System.currentTimeMillis() - start}")
        return ShellResult(-1, "timeout")
    }

    fun destroy() = lock.withLock {
        running = false
        try { writer?.write("exit\n"); writer?.flush() } catch (_: Exception) {}
        try { process?.destroy() } catch (_: Exception) {}
        process = null; writer = null; reader = null
    }
}
