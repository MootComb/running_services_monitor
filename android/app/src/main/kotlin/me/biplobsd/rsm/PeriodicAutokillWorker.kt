package me.biplobsd.rsm

import android.content.Context
import androidx.work.CoroutineWorker
import androidx.work.WorkerParameters
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

class PeriodicAutokillWorker(ctx: Context, params: WorkerParameters) : CoroutineWorker(ctx, params) {
    override suspend fun doWork(): Result = withContext(Dispatchers.IO) {
        try {
            val prefs = applicationContext.getSharedPreferences("rsm_autokill", Context.MODE_PRIVATE)
            val blacklist = prefs.getStringSet("blacklist", emptySet()) ?: emptySet()
            for (pkg in blacklist) {
                Runtime.getRuntime().exec(arrayOf("su", "-c", "am force-stop $pkg")).waitFor()
            }
            Result.success()
        } catch (e: Exception) {
            Result.retry()
        }
    }
}
