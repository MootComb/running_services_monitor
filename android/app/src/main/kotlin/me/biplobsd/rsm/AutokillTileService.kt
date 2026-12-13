package me.biplobsd.rsm

import android.content.Intent
import android.service.quicksettings.Tile
import android.service.quicksettings.TileService

class AutokillTileService : TileService() {
    override fun onStartListening() {
        qsTile?.state = Tile.STATE_INACTIVE
        qsTile?.label = "RSM Autokill"
        qsTile?.updateTile()
    }

    override fun onClick() {
        qsTile?.state = Tile.STATE_ACTIVE
        qsTile?.updateTile()
        val intent = Intent(this, MainActivity::class.java).apply {
            action = "me.biplobsd.rsm.AUTOKILL"
            flags = Intent.FLAG_ACTIVITY_NEW_TASK
        }
        startActivityAndCollapse(intent)
    }
}
