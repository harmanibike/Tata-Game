extends Control

const BG := Color("#101629")
const PANEL := Color("#1b2742")
const ACCENT := Color("#55d6be")
const TEXT_MAIN := Color("#f4f7ff")
const TEXT_MUTED := Color("#aab6d3")

func _ready() -> void:
	_build_lobby()

func _build_lobby() -> void:
	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 52)
	margin.add_theme_constant_override("margin_top", 34)
	margin.add_theme_constant_override("margin_right", 52)
	margin.add_theme_constant_override("margin_bottom", 34)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 22)
	margin.add_child(layout)

	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", 14)
	layout.add_child(header)

	var brand := Label.new()
	brand.text = "TATA GAME"
	brand.add_theme_font_size_override("font_size", 34)
	brand.add_theme_color_override("font_color", TEXT_MAIN)
	header.add_child(brand)

	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(spacer)

	var status := Label.new()
	status.text = "OFFLINE READY"
	status.add_theme_font_size_override("font_size", 15)
	status.add_theme_color_override("font_color", ACCENT)
	header.add_child(status)

	var welcome := Label.new()
	welcome.text = "Mainkan dunia retro buatan Tata."
	welcome.add_theme_font_size_override("font_size", 25)
	welcome.add_theme_color_override("font_color", TEXT_MUTED)
	layout.add_child(welcome)

	var section := Label.new()
	section.text = "PILIH PETUALANGAN"
	section.add_theme_font_size_override("font_size", 17)
	section.add_theme_color_override("font_color", ACCENT)
	layout.add_child(section)

	var games := HBoxContainer.new()
	games.size_flags_vertical = Control.SIZE_EXPAND_FILL
	games.add_theme_constant_override("separation", 18)
	layout.add_child(games)

	_add_game_tile(games, "PIXEL HERO", "Platformer 2D", "SEGERA HADIR")
	_add_game_tile(games, "GALAXY WAR", "Space shooter", "SEGERA HADIR")
	_add_game_tile(games, "TURBO RACE", "Retro racing", "SEGERA HADIR")

	var footer := Label.new()
	footer.text = "LIBRARY  •  STORE  •  IMPORT GAME  •  SETTINGS"
	footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer.add_theme_font_size_override("font_size", 14)
	footer.add_theme_color_override("font_color", TEXT_MUTED)
	layout.add_child(footer)

	var library_button := Button.new()
	library_button.text = "BUKA GAME LIBRARY"
	library_button.custom_minimum_size = Vector2(260, 48)
	library_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	library_button.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/library/library.tscn"))
	layout.add_child(library_button)

func _add_game_tile(parent: HBoxContainer, title: String, genre: String, state: String) -> void:
	var panel := PanelContainer.new()
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var style := StyleBoxFlat.new()
	style.bg_color = PANEL
	style.set_corner_radius_all(18)
	style.set_content_margin_all(20)
	panel.add_theme_stylebox_override("panel", style)
	parent.add_child(panel)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 12)
	panel.add_child(content)

	var art := ColorRect.new()
	art.custom_minimum_size = Vector2(0, 145)
	art.color = Color("#263a5c")
	content.add_child(art)

	var name_label := Label.new()
	name_label.text = title
	name_label.add_theme_font_size_override("font_size", 22)
	name_label.add_theme_color_override("font_color", TEXT_MAIN)
	content.add_child(name_label)

	var genre_label := Label.new()
	genre_label.text = genre
	genre_label.add_theme_font_size_override("font_size", 15)
	genre_label.add_theme_color_override("font_color", TEXT_MUTED)
	content.add_child(genre_label)

	var state_label := Label.new()
	state_label.text = state
	state_label.add_theme_font_size_override("font_size", 13)
	state_label.add_theme_color_override("font_color", ACCENT)
	content.add_child(state_label)
