extends RefCounted
class_name AndroidDocumentPicker

signal file_selected(path: String)
signal picker_error(message: String)
signal picker_cancelled

const PLUGIN_NAME := "TataDocumentPicker"

var _plugin: Object

func _init() -> void:
	if Engine.has_singleton(PLUGIN_NAME):
		_plugin = Engine.get_singleton(PLUGIN_NAME)
		_plugin.file_selected.connect(_on_file_selected)
		_plugin.picker_error.connect(_on_picker_error)
		_plugin.picker_cancelled.connect(_on_picker_cancelled)

func is_available() -> bool:
	return _plugin != null

func open_picker() -> void:
	if _plugin == null:
		picker_error.emit("Fitur pemilih file Android tidak tersedia pada build ini.")
		return
	_plugin.openDocumentPicker()

func _on_file_selected(path: String) -> void:
	file_selected.emit(path)

func _on_picker_error(message: String) -> void:
	picker_error.emit(message)

func _on_picker_cancelled() -> void:
	picker_cancelled.emit()
