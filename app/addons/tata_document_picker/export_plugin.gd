@tool
extends EditorPlugin

var export_plugin: EditorExportPlugin

func _enter_tree() -> void:
	export_plugin = TataDocumentPickerExport.new()
	add_export_plugin(export_plugin)

func _exit_tree() -> void:
	if export_plugin != null:
		remove_export_plugin(export_plugin)
		export_plugin = null

class TataDocumentPickerExport extends EditorExportPlugin:
	func _supports_platform(platform: EditorExportPlatform) -> bool:
		return platform is EditorExportPlatformAndroid

	func _get_android_libraries(platform: EditorExportPlatform, debug: bool) -> PackedStringArray:
		var library_path := "res://addons/tata_document_picker/bin/release/TataDocumentPicker.aar"
		if FileAccess.file_exists(library_path):
			return PackedStringArray([library_path])
		push_error("TataDocumentPicker.aar belum tersedia. Jalankan build Android plugin terlebih dahulu.")
		return PackedStringArray()

	func _get_name() -> String:
		return "TataDocumentPicker"
