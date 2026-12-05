package com.harmanibike.tatagame.documentpicker

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.provider.OpenableColumns
import android.util.Log
import org.godotengine.godot.Godot
import org.godotengine.godot.plugin.GodotPlugin
import org.godotengine.godot.plugin.SignalInfo
import org.godotengine.godot.plugin.UsedByGodot
import java.io.File
import java.io.FileOutputStream

class TataDocumentPickerPlugin(godot: Godot) : GodotPlugin(godot) {
    companion object {
        private const val REQUEST_PICK_PACKAGE = 7314
    }

    override fun getPluginName() = "TataDocumentPicker"

    override fun getPluginSignals(): MutableSet<SignalInfo> {
        return mutableSetOf(
            SignalInfo("file_selected", String::class.java),
            SignalInfo("picker_error", String::class.java),
            SignalInfo("picker_cancelled")
        )
    }

    @UsedByGodot
    fun openDocumentPicker() {
        val activity = getActivity()
        if (activity == null) {
            emitSignal("picker_error", "Aktivitas Android tidak tersedia.")
            return
        }

        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "*/*"
            putExtra(
                Intent.EXTRA_MIME_TYPES,
                arrayOf(
                    "application/zip",
                    "application/x-zip-compressed",
                    "application/octet-stream"
                )
            )
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }

        try {
            activity.runOnUiThread {
                activity.startActivityForResult(intent, REQUEST_PICK_PACKAGE)
            }
        } catch (exception: Exception) {
            Log.e("TataDocumentPicker", "Unable to open document picker", exception)
            emitSignal("picker_error", "Pemilih dokumen Android gagal dibuka.")
        }
    }

    override fun onMainActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onMainActivityResult(requestCode, resultCode, data)
        if (requestCode != REQUEST_PICK_PACKAGE) return

        if (resultCode != Activity.RESULT_OK || data?.data == null) {
            emitSignal("picker_cancelled")
            return
        }

        copySelectedDocument(data.data!!)
    }

    private fun copySelectedDocument(uri: Uri) {
        val activity = getActivity()
        if (activity == null) {
            emitSignal("picker_error", "Aktivitas Android tidak tersedia.")
            return
        }

        try {
            val displayName = queryDisplayName(uri)
            if (!displayName.endsWith(".tata-game", true)) {
                emitSignal("picker_error", "Format harus .tata-game. File ZIP biasa tidak diterima.")
                return
            }
            val destination = File(activity.cacheDir, "tata_import_${System.currentTimeMillis()}.tata-game")
            val input = activity.contentResolver.openInputStream(uri)
                ?: throw IllegalStateException("Dokumen tidak dapat dibaca.")

            input.use { source ->
                FileOutputStream(destination).use { target ->
                    source.copyTo(target)
                }
            }

            if (!destination.isFile || destination.length() <= 0L) {
                destination.delete()
                throw IllegalStateException("Dokumen kosong atau gagal disalin.")
            }

            emitSignal("file_selected", destination.absolutePath)
        } catch (exception: Exception) {
            Log.e("TataDocumentPicker", "Unable to copy selected package", exception)
            emitSignal("picker_error", "Gagal membaca file: ${exception.message ?: "kesalahan tidak diketahui"}")
        }
    }

    private fun queryDisplayName(uri: Uri): String {
        val activity = getActivity() ?: return ""
        activity.contentResolver.query(uri, null, null, null, null)?.use { cursor ->
            val nameIndex = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
            if (nameIndex >= 0 && cursor.moveToFirst()) {
                return cursor.getString(nameIndex) ?: ""
            }
        }
        return ""
    }
}
