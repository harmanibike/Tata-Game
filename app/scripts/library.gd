extends Control

const BG := Color("#101629")
const PANEL := Color("#1b2742")
const ACCENT := Color("#55d6be")
const MAIN := Color("#f4f7ff")
const MUTED := Color("#aab6d3")

var list_container: VBoxContainer
var status_label: Label
var file_dialog: FileDialog
var android_picker: AndroidDocumentPicker
var confirm_dialog: ConfirmationDialog
var pending_delete_id := ""

func _ready() -> void:
	_build_ui()
	android_picker = AndroidDocumentPicker.new()
	android_picker.file_selected.connect(_on_android_file_selected)
	android_picker.picker_error.connect(_on_android_picker_error)
	android_picker.picker_cancelled.connect(_on_android_picker_cancelled)
	GameManager.library_changed.connect(_refresh_library)
	GameManager.operation_finished.connect(_on_operation_finished)
	_refresh_library()

func _build_ui() -> void:
	var bg := ColorRect.new()
	bg.color = BG
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 48)
	margin.add_theme_constant_override("margin_top", 30)
	margin.add_theme_constant_override("margin_right", 48)
	margin.add_theme_constant_override("margin_bottom", 30)
	add_child(margin)

	var root := VBoxContainer.new()
	root.add_theme_constant_override("separation", 16)
	margin.add_child(root)

	var header := HBoxContainer.new()
	root.add_child(header)
	var title := Label.new()
	title.text = "GAME LIBRARY"
	title.add_theme_font_size_override("font_size", 30)
	title.add_theme_color_override("font_color", MAIN)
	header.add_child(title)
	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(spacer)
	var back := Button.new()
	back.text = "KEMBALI"
	back.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/boot/main.tscn"))
	header.add_child(back)

	var description := Label.new()
	description.text = "Game yang terpasang tersimpan di perangkat dan dapat dimainkan secara offline."
	description.add_theme_font_size_override("font_size", 16)
	description.add_theme_color_override("font_color", MUTED)
	root.add_child(description)

	var actions := HBoxContainer.new()
	actions.add_theme_constant_override("separation", 12)
	root.add_child(actions)
	var import_button := Button.new()
	import_button.text = "IMPORT .TATA-GAME / ZIP"
	import_button.custom_minimum_size = Vector2(230, 48)
	import_button.pressed.connect(_open_import_dialog)
	actions.add_child(import_button)
	var refresh_button := Button.new()
	refresh_button.text = "MUAT ULANG"
	refresh_button.custom_minimum_size = Vector2(140, 48)
	refresh_button.pressed.connect(_refresh_library)
	actions.add_child(refresh_button)

	status_label = Label.new()
	status_label.text = "Memuat pustaka..."
	status_label.add_theme_color_override("font_color", ACCENT)
	root.add_child(status_label)

	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	root.add_child(scroll)
	list_container = VBoxContainer.new()
	list_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list_container.add_theme_constant_override("separation", 10)
	scroll.add_child(list_container)

	file_dialog = FileDialog.new()
	file_dialog.title = "Pilih paket game Tata"
	file_dialog.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	file_dialog.access = FileDialog.ACCESS_FILESYSTEM
	file_dialog.add_filter("*.zip,*.tata-game; Paket game Tata")
	file_dialog.file_selected.connect(_on_file_selected)
	add_child(file_dialog)

	confirm_dialog = ConfirmationDialog.new()
	confirm_dialog.title = "Hapus game?"
	confirm_dialog.dialog_text = "Game akan dihapus dari perangkat. Lanjutkan?"
	confirm_dialog.confirmed.connect(_confirm_delete)
	add_child(confirm_dialog)

func _refresh_library() -> void:
	if list_container == null:
		return
	for child in list_container.get_children():
		child.queue_free()
	var games: Array[Dictionary] = GameManager.get_installed_games()
	if games.is_empty():
		var empty := Label.new()
		empty.text = "Belum ada game terpasang. Gunakan tombol IMPORT untuk memasang paket game."
		empty.add_theme_font_size_override("font_size", 19)
		empty.add_theme_color_override("font_color", MUTED)
		list_container.add_child(empty)
		status_label.text = "0 GAME TERPASANG"
		return
	status_label.text = str(games.size()) + " GAME TERPASANG"
	for game in games:
		_add_game_row(game)

func _add_game_row(game: Dictionary) -> void:
	var panel := PanelContainer.new()
	var style := StyleBoxFlat.new()
	style.bg_color = PANEL
	style.set_corner_radius_all(12)
	style.set_content_margin_all(14)
	panel.add_theme_stylebox_override("panel", style)
	list_container.add_child(panel)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	panel.add_child(row)
	var details := VBoxContainer.new()
	details.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(details)
	var name := Label.new()
	name.text = str(game.get("title", game.get("id", "Game")))
	name.add_theme_font_size_override("font_size", 21)
	name.add_theme_color_override("font_color", MAIN)
	details.add_child(name)
	var info := Label.new()
	info.text = str(game.get("genre", game.get("content_type", "Game"))) + "  •  v" + str(game.get("version", "1.0"))
	info.add_theme_color_override("font_color", MUTED)
	details.add_child(info)
	var play := Button.new()
	play.text = "MAIN"
	play.custom_minimum_size = Vector2(100, 44)
	play.pressed.connect(func(): GameManager.play_game(str(game.get("id", ""))))
	row.add_child(play)
	var state := Label.new()
	state.text = "TERPASANG"
	state.add_theme_color_override("font_color", ACCENT)
	row.add_child(state)
	var remove := Button.new()
	remove.text = "HAPUS"
	remove.pressed.connect(func():
		pending_delete_id = str(game.get("id", ""))
		confirm_dialog.dialog_text = "Hapus " + str(game.get("title", "game ini")) + " dari perangkat?"
		confirm_dialog.popup_centered()
	)
	row.add_child(remove)

func _open_import_dialog() -> void:
	if OS.has_feature("android"):
		if android_picker != null and android_picker.is_available():
			status_label.text = "Pilih file ZIP atau TATA-GAME dari penyimpanan perangkat."
			android_picker.open_picker()
		else:
			status_label.text = "Pemilih file Android belum tersedia. Perbarui aplikasi ke build terbaru."
			status_label.add_theme_color_override("font_color", Color("#ff8d8d"))
		return
	file_dialog.popup_centered_ratio(0.8)

func _on_android_file_selected(path: String) -> void:
	status_label.text = "Memeriksa dan memasang paket..."
	GameManager.install_from_zip(path)
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)

func _on_android_picker_error(message: String) -> void:
	status_label.text = message
	status_label.add_theme_color_override("font_color", Color("#ff8d8d"))

func _on_android_picker_cancelled() -> void:
	status_label.text = "Pemilihan file dibatalkan."

func _on_file_selected(path: String) -> void:
	GameManager.install_from_zip(path)

func _confirm_delete() -> void:
	if not pending_delete_id.is_empty():
		GameManager.remove_game(pending_delete_id)
	pending_delete_id = ""

func _on_operation_finished(success: bool, message: String) -> void:
	status_label.text = message
	status_label.add_theme_color_override("font_color", ACCENT if success else Color("#ff8d8d"))
