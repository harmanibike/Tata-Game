extends Control

const BG := Color("#080D1B")
const PANEL := Color("#111B30")
const PANEL_LIGHT := Color("#192744")
const ACCENT := Color("#69F0D1")
const MAIN := Color("#F4F7FF")
const MUTED := Color("#91A0BC")
const LINE := Color("#263653")

var list_container: VBoxContainer
var status_label: Label
var file_dialog: FileDialog
var android_picker: AndroidDocumentPicker
var confirm_dialog: ConfirmationDialog
var pending_delete_id := ""
var shop_dialog: AcceptDialog

func _ready() -> void:
	if OS.has_feature("android"):
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	_build_ui()
	android_picker = AndroidDocumentPicker.new()
	android_picker.file_selected.connect(_on_android_file_selected)
	android_picker.picker_error.connect(_on_android_picker_error)
	android_picker.picker_cancelled.connect(_on_android_picker_cancelled)
	GameManager.library_changed.connect(_refresh_library)
	GameManager.operation_finished.connect(_on_operation_finished)
	_refresh_library()

func _build_ui() -> void:
	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 38)
	margin.add_theme_constant_override("margin_top", 22)
	margin.add_theme_constant_override("margin_right", 38)
	margin.add_theme_constant_override("margin_bottom", 20)
	add_child(margin)

	var root := VBoxContainer.new()
	root.add_theme_constant_override("separation", 14)
	margin.add_child(root)

	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", 12)
	root.add_child(header)

	var title_stack := VBoxContainer.new()
	title_stack.add_theme_constant_override("separation", 1)
	header.add_child(title_stack)
	var title := Label.new()
	title.text = "GAME LIBRARY"
	title.add_theme_font_size_override("font_size", 27)
	title.add_theme_color_override("font_color", MAIN)
	title_stack.add_child(title)
	var subtitle := Label.new()
	subtitle.text = "Kelola koleksi game di perangkatmu"
	subtitle.add_theme_font_size_override("font_size", 12)
	subtitle.add_theme_color_override("font_color", MUTED)
	title_stack.add_child(subtitle)

	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(spacer)

	var shop_button := Button.new()
	shop_button.text = "★  TOKO KOIN"
	shop_button.custom_minimum_size = Vector2(132, 44)
	_style_button(shop_button, PANEL_LIGHT, ACCENT)
	shop_button.pressed.connect(_open_coin_shop)
	header.add_child(shop_button)

	var import_button := Button.new()
	import_button.text = "＋  IMPORT GAME"
	import_button.custom_minimum_size = Vector2(176, 44)
	_style_button(import_button, ACCENT, BG)
	import_button.pressed.connect(_open_import_dialog)
	header.add_child(import_button)

	var back := Button.new()
	back.text = "KEMBALI"
	back.custom_minimum_size = Vector2(112, 44)
	_style_button(back, PANEL_LIGHT, MAIN)
	back.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/boot/main.tscn"))
	header.add_child(back)

	var toolbar := PanelContainer.new()
	var toolbar_style := _panel_style(PANEL, 15)
	toolbar_style.set_content_margin(SIDE_LEFT, 16)
	toolbar_style.set_content_margin(SIDE_RIGHT, 16)
	toolbar_style.set_content_margin(SIDE_TOP, 11)
	toolbar_style.set_content_margin(SIDE_BOTTOM, 11)
	toolbar.add_theme_stylebox_override("panel", toolbar_style)
	root.add_child(toolbar)

	var toolbar_row := HBoxContainer.new()
	toolbar_row.add_theme_constant_override("separation", 12)
	toolbar.add_child(toolbar_row)
	status_label = Label.new()
	status_label.text = "MEMUAT KOLEKSI..."
	status_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	status_label.add_theme_font_size_override("font_size", 12)
	status_label.add_theme_color_override("font_color", ACCENT)
	toolbar_row.add_child(status_label)
	var offline := Label.new()
	offline.text = "●  LOCAL LIBRARY"
	offline.add_theme_font_size_override("font_size", 11)
	offline.add_theme_color_override("font_color", MUTED)
	toolbar_row.add_child(offline)
	var refresh_button := Button.new()
	refresh_button.text = "↻"
	refresh_button.custom_minimum_size = Vector2(38, 34)
	_style_button(refresh_button, PANEL_LIGHT, MAIN)
	refresh_button.pressed.connect(_refresh_library)
	toolbar_row.add_child(refresh_button)

	var section := Label.new()
	section.text = "KOLEKSI GAME"
	section.add_theme_font_size_override("font_size", 13)
	section.add_theme_color_override("font_color", MAIN)
	root.add_child(section)

	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	root.add_child(scroll)
	list_container = VBoxContainer.new()
	list_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list_container.add_theme_constant_override("separation", 10)
	scroll.add_child(list_container)

	file_dialog = FileDialog.new()
	file_dialog.title = "Pilih paket game Tata"
	file_dialog.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	file_dialog.access = FileDialog.ACCESS_FILESYSTEM
	file_dialog.add_filter("*.tata-game; Paket game Tata")
	file_dialog.file_selected.connect(_on_file_selected)
	add_child(file_dialog)

	confirm_dialog = ConfirmationDialog.new()
	confirm_dialog.title = "Hapus game?"
	confirm_dialog.dialog_text = "Game akan dihapus dari perangkat. Lanjutkan?"
	confirm_dialog.confirmed.connect(_confirm_delete)
	add_child(confirm_dialog)


func _open_coin_shop() -> void:
	if shop_dialog != null and is_instance_valid(shop_dialog):
		shop_dialog.queue_free()
	shop_dialog = AcceptDialog.new()
	shop_dialog.title = "TOKO KOIN"
	shop_dialog.dialog_text = ""
	shop_dialog.min_size = Vector2i(540, 460)
	add_child(shop_dialog)
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(500, 360)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	shop_dialog.add_child(scroll)
	var content := VBoxContainer.new()
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	content.add_theme_constant_override("separation", 10)
	scroll.add_child(content)
	var balance := Label.new()
	balance.name = "WalletBalance"
	balance.text = "DOMPET: %d KOIN" % GameManager.get_wallet_coins()
	balance.add_theme_font_size_override("font_size", 19)
	balance.add_theme_color_override("font_color", ACCENT)
	content.add_child(balance)
	var note := Label.new()
	note.text = "Warna mobil dan kostum karakter. Item yang sudah dibeli bisa dipakai lagi tanpa biaya."
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.add_theme_font_size_override("font_size", 12)
	note.add_theme_color_override("font_color", MUTED)
	content.add_child(note)
	_add_shop_item(content, "red", "Merah Sport", 0)
	_add_shop_item(content, "blue", "Biru Elektrik", 50)
	_add_shop_item(content, "green", "Hijau Neon", 75)
	_add_shop_item(content, "gold", "Emas Premium", 120)
	_add_shop_item(content, "purple", "Ungu Royal", 150)
	var character_header := Label.new()
	character_header.text = "KOSTUM KARAKTER 2D & 3D"
	character_header.add_theme_font_size_override("font_size", 15)
	character_header.add_theme_color_override("font_color", ACCENT)
	content.add_child(character_header)
	_add_character_skin_item(content, "default", "Petualang Klasik", 0)
	_add_character_skin_item(content, "ocean", "Penjelajah Samudra", 60)
	_add_character_skin_item(content, "forest", "Penjaga Hutan", 90)
	_add_character_skin_item(content, "royal", "Ksatria Royal", 140)
	_add_character_skin_item(content, "sunset", "Pelari Senja", 180)
	var footer := Label.new()
	footer.text = "Kostum yang dipakai akan terlihat pada karakter pemain 2D dan karakter pilihan di lingkungan 3D."
	footer.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	footer.add_theme_font_size_override("font_size", 11)
	footer.add_theme_color_override("font_color", MUTED)
	content.add_child(footer)
	shop_dialog.confirmed.connect(func(): shop_dialog.queue_free())
	shop_dialog.popup_centered()


func _add_character_skin_item(parent: VBoxContainer, item_id: String, item_name: String, price: int) -> void:
	var owned := GameManager.get_owned_character_skins()
	var equipped := GameManager.get_equipped_character_skin()
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	parent.add_child(row)
	var title := Label.new()
	title.text = item_name
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.add_theme_color_override("font_color", MAIN)
	row.add_child(title)
	var button := Button.new()
	if equipped == item_id:
		button.text = "DIPAKAI"
		button.disabled = true
	elif owned.has(item_id):
		button.text = "PAKAI"
	else:
		button.text = "GRATIS" if price == 0 else "%d KOIN" % price
	button.custom_minimum_size = Vector2(116, 36)
	_style_button(button, ACCENT if equipped != item_id else PANEL_LIGHT, BG if equipped != item_id else MUTED)
	button.pressed.connect(func():
		var success := GameManager.equip_character_skin(item_id) if owned.has(item_id) else GameManager.purchase_character_skin(item_id, price)
		if success:
			_open_coin_shop()
		else:
			button.text = "KOIN KURANG"
			button.disabled = true
	)
	row.add_child(button)

func _add_shop_item(parent: VBoxContainer, item_id: String, item_name: String, price: int) -> void:
	var owned := GameManager.get_owned_cosmetics()
	var equipped := GameManager.get_equipped_car_color()
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	parent.add_child(row)
	var title := Label.new()
	title.text = item_name
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.add_theme_color_override("font_color", MAIN)
	row.add_child(title)
	var button := Button.new()
	if equipped == item_id:
		button.text = "DIPAKAI"
		button.disabled = true
	elif owned.has(item_id):
		button.text = "PAKAI"
	else:
		button.text = "GRATIS" if price == 0 else "%d KOIN" % price
	button.custom_minimum_size = Vector2(116, 36)
	_style_button(button, ACCENT if equipped != item_id else PANEL_LIGHT, BG if equipped != item_id else MUTED)
	button.pressed.connect(func():
		var success := GameManager.equip_cosmetic(item_id) if owned.has(item_id) else GameManager.purchase_cosmetic(item_id, price)
		if success:
			_open_coin_shop()
		else:
			button.text = "KOIN KURANG"
			button.disabled = true
	)
	row.add_child(button)

func _refresh_library() -> void:
	if list_container == null:
		return
	for child in list_container.get_children():
		child.queue_free()
	var games: Array[Dictionary] = GameManager.get_installed_games()
	if games.is_empty():
		status_label.text = "BELUM ADA GAME TERPASANG"
		var empty_panel := PanelContainer.new()
		var empty_style := _panel_style(PANEL, 20)
		empty_style.set_content_margin_all(24)
		empty_panel.add_theme_stylebox_override("panel", empty_style)
		list_container.add_child(empty_panel)
		var empty_content := VBoxContainer.new()
		empty_content.alignment = BoxContainer.ALIGNMENT_CENTER
		empty_content.add_theme_constant_override("separation", 8)
		empty_panel.add_child(empty_content)
		var icon := Label.new()
		icon.text = "＋"
		icon.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		icon.add_theme_font_size_override("font_size", 36)
		icon.add_theme_color_override("font_color", ACCENT)
		empty_content.add_child(icon)
		var empty_title := Label.new()
		empty_title.text = "Koleksimu masih kosong"
		empty_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		empty_title.add_theme_font_size_override("font_size", 19)
		empty_title.add_theme_color_override("font_color", MAIN)
		empty_content.add_child(empty_title)
		var empty_desc := Label.new()
		empty_desc.text = "Import paket .TATA-GAME untuk mulai bermain."
		empty_desc.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		empty_desc.add_theme_font_size_override("font_size", 12)
		empty_desc.add_theme_color_override("font_color", MUTED)
		empty_content.add_child(empty_desc)
		var empty_import := Button.new()
		empty_import.text = "IMPORT GAME"
		empty_import.custom_minimum_size = Vector2(160, 40)
		empty_import.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		_style_button(empty_import, ACCENT, BG)
		empty_import.pressed.connect(_open_import_dialog)
		empty_content.add_child(empty_import)
		return
	status_label.text = str(games.size()) + " GAME TERPASANG"
	for game in games:
		_add_game_row(game)

func _add_game_row(game: Dictionary) -> void:
	var panel := PanelContainer.new()
	var style := _panel_style(PANEL, 16)
	style.set_content_margin(SIDE_LEFT, 16)
	style.set_content_margin(SIDE_RIGHT, 16)
	style.set_content_margin(SIDE_TOP, 12)
	style.set_content_margin(SIDE_BOTTOM, 12)
	panel.add_theme_stylebox_override("panel", style)
	list_container.add_child(panel)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	panel.add_child(row)

	var cover := TextureRect.new()
	cover.custom_minimum_size = Vector2(148, 82)
	cover.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	cover.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	cover.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	cover.texture = _load_pack_image(game, str(game.get("banner", "")))
	if cover.texture == null:
		var fallback := _panel_style(PANEL_LIGHT, 12)
		cover.add_theme_stylebox_override("panel", fallback)
	row.add_child(cover)

	var details := VBoxContainer.new()
	details.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	details.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	details.add_theme_constant_override("separation", 4)
	row.add_child(details)
	var name := Label.new()
	name.text = str(game.get("title", game.get("id", "Game")))
	name.add_theme_font_size_override("font_size", 18)
	name.add_theme_color_override("font_color", MAIN)
	details.add_child(name)
	var info := Label.new()
	var levels: Array = game.get("levels", [])
	var unlocked := GameManager.get_unlocked_level(str(game.get("id", "")))
	if not levels.is_empty():
		info.text = str(game.get("genre", game.get("content_type", "Game"))).to_upper() + "  •  LEVEL " + str(mini(unlocked + 1, levels.size())) + "/" + str(levels.size()) + " TERBUKA"
	else:
		info.text = str(game.get("genre", game.get("content_type", "Game"))).to_upper() + "  •  VERSION " + str(game.get("version", "1.0"))
	info.add_theme_font_size_override("font_size", 11)
	info.add_theme_color_override("font_color", MUTED)
	details.add_child(info)

	var state := Label.new()
	state.text = "●  INSTALLED"
	state.add_theme_font_size_override("font_size", 10)
	state.add_theme_color_override("font_color", ACCENT)
	row.add_child(state)

	var actions := VBoxContainer.new()
	actions.add_theme_constant_override("separation", 6)
	row.add_child(actions)
	var detail_button := Button.new()
	detail_button.text = "INFO"
	detail_button.custom_minimum_size = Vector2(88, 36)
	_style_button(detail_button, PANEL_LIGHT, MAIN)
	detail_button.pressed.connect(func(): _open_game_details(game))
	actions.add_child(detail_button)
	var play := Button.new()
	play.text = "MAIN  ▶"
	play.custom_minimum_size = Vector2(104, 42)
	_style_button(play, ACCENT, BG)
	play.pressed.connect(func(): _open_level_picker(game, play))
	actions.add_child(play)

	var remove := Button.new()
	remove.text = "HAPUS"
	remove.custom_minimum_size = Vector2(82, 42)
	_style_button(remove, PANEL_LIGHT, MAIN)
	remove.pressed.connect(func():
		pending_delete_id = str(game.get("id", ""))
		confirm_dialog.dialog_text = "Hapus " + str(game.get("title", "game ini")) + " dari perangkat?"
		confirm_dialog.popup_centered()
	)
	row.add_child(remove)


func _load_pack_image(game: Dictionary, relative_path: String) -> Texture2D:
	if relative_path.is_empty():
		return null
	var game_id := str(game.get("id", ""))
	var full_path := "user://games".path_join(game_id).path_join(relative_path)
	if not FileAccess.file_exists(full_path):
		return null
	var image := Image.new()
	if image.load(full_path) != OK:
		return null
	return ImageTexture.create_from_image(image)


func _open_game_details(game: Dictionary) -> void:
	var dialog := AcceptDialog.new()
	dialog.title = str(game.get("title", "Detail Game"))
	dialog.dialog_text = ""
	dialog.min_size = Vector2i(620, 560)
	add_child(dialog)
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(580, 450)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	dialog.add_child(scroll)
	var content := VBoxContainer.new()
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	content.add_theme_constant_override("separation", 10)
	scroll.add_child(content)
	var banner := TextureRect.new()
	banner.custom_minimum_size = Vector2(560, 190)
	banner.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	banner.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	banner.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	banner.texture = _load_pack_image(game, str(game.get("banner", "")))
	if banner.texture != null:
		content.add_child(banner)
	var title := Label.new()
	title.text = str(game.get("title", "Game"))
	title.add_theme_font_size_override("font_size", 24)
	title.add_theme_color_override("font_color", MAIN)
	content.add_child(title)
	var meta := Label.new()
	meta.text = "%s  •  %s  •  v%s" % [str(game.get("genre", game.get("content_type", "Game"))).to_upper(), str(game.get("content_type", "2D")).to_upper(), str(game.get("version", "1.0"))]
	meta.add_theme_color_override("font_color", ACCENT)
	meta.add_theme_font_size_override("font_size", 12)
	content.add_child(meta)
	var description := Label.new()
	description.text = str(game.get("description", "Belum ada keterangan game."))
	description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	description.add_theme_color_override("font_color", MAIN)
	content.add_child(description)
	var levels: Array = game.get("levels", [])
	var level_info := Label.new()
	level_info.text = "JUMLAH LEVEL: %d" % levels.size() if not levels.is_empty() else "MODE: %s" % str(game.get("content_type", "2D")).to_upper()
	level_info.add_theme_color_override("font_color", MUTED)
	content.add_child(level_info)
	var controls := str(game.get("controls", ""))
	if not controls.is_empty():
		var control_label := Label.new()
		control_label.text = "KONTROL: " + controls
		control_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		control_label.add_theme_color_override("font_color", MUTED)
		content.add_child(control_label)
	var previews: Array = game.get("previews", [])
	if not previews.is_empty():
		var preview_title := Label.new()
		preview_title.text = "SCREENSHOT / PREVIEW GAME"
		preview_title.add_theme_color_override("font_color", ACCENT)
		content.add_child(preview_title)
		for preview_path in previews:
			var texture := _load_pack_image(game, str(preview_path))
			if texture == null:
				continue
			var preview := TextureRect.new()
			preview.custom_minimum_size = Vector2(540, 220)
			preview.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			preview.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
			preview.texture = texture
			content.add_child(preview)
	dialog.confirmed.connect(func(): dialog.queue_free())
	dialog.canceled.connect(func(): dialog.queue_free())
	dialog.popup_centered()


func _open_level_picker(game: Dictionary, _anchor: Control) -> void:
	var game_id := str(game.get("id", ""))
	var levels: Array = game.get("levels", [])
	if levels.is_empty():
		GameManager.play_game(game_id)
		return
	var unlocked := GameManager.get_unlocked_level(game_id)
	var picker := PopupMenu.new()
	picker.name = "LevelPicker"
	picker.add_theme_font_size_override("font_size", 16)
	for index in range(levels.size()):
		var level_info: Dictionary = levels[index]
		var is_open := index <= unlocked
		var state := "TERBUKA" if is_open else "TERKUNCI"
		picker.add_item("LEVEL %d  •  %s  •  %s" % [index + 1, str(level_info.get("title", "Level %d" % (index + 1))), state], index)
		picker.set_item_disabled(index, not is_open)
	picker.id_pressed.connect(func(level_index: int):
		GameManager.play_game(game_id, level_index)
		picker.queue_free()
	)
	add_child(picker)
	picker.popup_centered(Vector2i(440, mini(100 + levels.size() * 54, 560)))

func _open_import_dialog() -> void:
	if OS.has_feature("android"):
		if android_picker != null and android_picker.is_available():
			status_label.text = "PILIH FILE .TATA-GAME..."
			android_picker.open_picker()
		else:
			status_label.text = "PEMILIH FILE ANDROID BELUM TERSEDIA."
			status_label.add_theme_color_override("font_color", Color("#FF8B9A"))
		return
	file_dialog.popup_centered_ratio(0.8)

func _on_android_file_selected(path: String) -> void:
	status_label.text = "MEMERIKSA DAN MEMASANG PAKET..."
	GameManager.install_from_tata_game(path)
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)

func _on_android_picker_error(message: String) -> void:
	status_label.text = message
	status_label.add_theme_color_override("font_color", Color("#FF8B9A"))

func _on_android_picker_cancelled() -> void:
	status_label.text = "PEMILIHAN FILE DIBATALKAN."

func _on_file_selected(path: String) -> void:
	GameManager.install_from_tata_game(path)

func _confirm_delete() -> void:
	if not pending_delete_id.is_empty():
		GameManager.remove_game(pending_delete_id)
	pending_delete_id = ""

func _on_operation_finished(success: bool, message: String) -> void:
	status_label.text = message.to_upper()
	status_label.add_theme_color_override("font_color", ACCENT if success else Color("#FF8B9A"))

func _panel_style(color: Color, radius: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = color
	style.set_corner_radius_all(radius)
	style.border_color = LINE
	style.set_border_width_all(1)
	return style

func _style_button(button: Button, fill: Color, foreground: Color) -> void:
	var normal := StyleBoxFlat.new()
	normal.bg_color = fill
	normal.set_corner_radius_all(11)
	normal.set_content_margin_all(8)
	var hover := normal.duplicate()
	hover.bg_color = fill.lightened(0.08)
	var pressed := normal.duplicate()
	pressed.bg_color = fill.darkened(0.12)
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_color_override("font_color", foreground)
	button.add_theme_color_override("font_hover_color", foreground)
	button.add_theme_color_override("font_pressed_color", foreground)
	button.add_theme_font_size_override("font_size", 12)
