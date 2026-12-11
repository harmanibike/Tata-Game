package com.harmanibike.tataretrosaf

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.provider.DocumentsContract
import android.database.Cursor
import android.provider.OpenableColumns
import org.godotengine.godot.Godot
import org.godotengine.godot.plugin.GodotPlugin
import org.godotengine.godot.plugin.UsedByGodot

class TataRetroSAFPlugin(godot: Godot) : GodotPlugin(godot) {
    override fun getPluginName() = BuildConfig.GODOT_PLUGIN_NAME

    private val prefs by lazy {
        activity!!.getSharedPreferences("tata_retro_shared_save", Context.MODE_PRIVATE)
    }

    private fun treeUri(): Uri? {
        val raw = prefs.getString("tree_uri", null) ?: return null
        return try { Uri.parse(raw) } catch (_: Exception) { null }
    }

    @UsedByGodot
    fun hasFolder(): Boolean = treeUri() != null

    @UsedByGodot
    fun chooseFolder() {
        runOnHostThread {
            val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE)
            intent.addFlags(
                Intent.FLAG_GRANT_READ_URI_PERMISSION or
                Intent.FLAG_GRANT_WRITE_URI_PERMISSION or
                Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION
            )
            activity?.startActivityForResult(intent, REQUEST_FOLDER)
        }
    }

    override fun onMainActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onMainActivityResult(requestCode, resultCode, data)
        if (requestCode != REQUEST_FOLDER || resultCode != Activity.RESULT_OK) return
        val uri = data?.data ?: return
        val flags = (data.flags and
            (Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION))
        try {
            activity?.contentResolver?.takePersistableUriPermission(uri, flags)
            prefs.edit().putString("tree_uri", uri.toString()).apply()
        } catch (_: Exception) {
            prefs.edit().putString("tree_uri", uri.toString()).apply()
        }
    }

    private fun findSaveDocument(tree: Uri): Uri? {
        val resolver = activity!!.contentResolver
        val treeId = DocumentsContract.getTreeDocumentId(tree)
        val children = DocumentsContract.buildChildDocumentsUriUsingTree(tree, treeId)
        var cursor: Cursor? = null
        try {
            cursor = resolver.query(
                children,
                arrayOf(DocumentsContract.Document.COLUMN_DOCUMENT_ID,
                    DocumentsContract.Document.COLUMN_DISPLAY_NAME),
                null, null, null
            )
            if (cursor != null) {
                val idIndex = cursor.getColumnIndex(DocumentsContract.Document.COLUMN_DOCUMENT_ID)
                val nameIndex = cursor.getColumnIndex(DocumentsContract.Document.COLUMN_DISPLAY_NAME)
                while (cursor.moveToNext()) {
                    if (nameIndex >= 0 && cursor.getString(nameIndex) == SAVE_FILE && idIndex >= 0) {
                        return DocumentsContract.buildDocumentUriUsingTree(tree, cursor.getString(idIndex))
                    }
                }
            }
        } catch (_: Exception) {
        } finally {
            cursor?.close()
        }
        return null
    }

    @UsedByGodot
    fun writeSave(contents: String): Boolean {
        val tree = treeUri() ?: return false
        return try {
            val resolver = activity!!.contentResolver
            val existing = findSaveDocument(tree)
            val target = existing ?: DocumentsContract.createDocument(
                resolver,
                DocumentsContract.buildDocumentUriUsingTree(tree, DocumentsContract.getTreeDocumentId(tree)),
                "application/octet-stream",
                SAVE_FILE
            )
            if (target == null) return false
            resolver.openOutputStream(target, "wt")?.use { stream ->
                stream.write(contents.toByteArray(Charsets.UTF_8))
                stream.flush()
            } ?: return false
            true
        } catch (_: Exception) {
            false
        }
    }

    @UsedByGodot
    fun readSave(): String {
        val tree = treeUri() ?: return ""
        return try {
            val target = findSaveDocument(tree) ?: return ""
            activity!!.contentResolver.openInputStream(target)?.bufferedReader(Charsets.UTF_8)?.use {
                it.readText()
            } ?: ""
        } catch (_: Exception) {
            ""
        }
    }

    companion object {
        private const val REQUEST_FOLDER = 7419
        private const val SAVE_FILE = "tata_retro_save.cfg"
    }
}
