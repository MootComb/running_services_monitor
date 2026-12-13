package me.biplobsd.rsm

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build

class PeriodicAutokillReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val prefs = context.getSharedPreferences("rsm_autokill", Context.MODE_PRIVATE)
        val blacklist = prefs.getStringSet("blacklist", emptySet()) ?: emptySet()
        for (pkg in blacklist) {
            try {
                Runtime.getRuntime().exec(arrayOf("su", "-c", "am force-stop $pkg")).waitFor()
            } catch (_: Exception) {}
        }
        if (prefs.getBoolean("enabled", false)) {
            PeriodicAutokillScheduler.schedule(context, prefs.getLong("interval_minutes", 30L))
        }
    }
}

object PeriodicAutokillScheduler {
    fun schedule(ctx: Context, intervalMinutes: Long) {
        val am = ctx.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val intent = Intent(ctx, PeriodicAutokillReceiver::class.java)
        val flags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE else PendingIntent.FLAG_UPDATE_CURRENT
        val pi = PendingIntent.getBroadcast(ctx, 0, intent, flags)
        val intervalMs = intervalMinutes * 60_000L
        am.setInexactRepeating(AlarmManager.RTC_WAKEUP, System.currentTimeMillis() + intervalMs, intervalMs, pi)
        ctx.getSharedPreferences("rsm_autokill", Context.MODE_PRIVATE).edit()
            .putBoolean("enabled", true)
            .putLong("interval_minutes", intervalMinutes)
            .apply()
    }

    fun cancel(ctx: Context) {
        val am = ctx.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val intent = Intent(ctx, PeriodicAutokillReceiver::class.java)
        val flags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE else PendingIntent.FLAG_UPDATE_CURRENT
        val pi = PendingIntent.getBroadcast(ctx, 0, intent, flags)
        am.cancel(pi)
        ctx.getSharedPreferences("rsm_autokill", Context.MODE_PRIVATE).edit().putBoolean("enabled", false).apply()
    }
}
