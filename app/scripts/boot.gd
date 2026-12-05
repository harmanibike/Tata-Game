extends Control

const BG := Color("#080D1B")
const PANEL := Color("#111B30")
const PANEL_LIGHT := Color("#192744")
const ACCENT := Color("#69F0D1")
const MAIN := Color("#F4F7FF")
const MUTED := Color("#91A0BC")
const LINE := Color("#263653")

func _ready() -> void:
	if OS.has_feature("android"):
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	_build_lobby()

func _build_lobby() -> void:
	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var glow := ColorRect.new()
	glow.color = Color("#10283A")
	glow.position = Vector2(760, -210)
	glow.size = Vector2(700, 470)
	glow.rotation = deg_to_rad(-18)
	add_child(glow)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 42)
	margin.add_theme_constant_override("margin_top", 24)
	margin.add_theme_constant_override("margin_right", 42)
	margin.add_theme_constant_override("margin_bottom", 22)
	add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 16)
	margin.add_child(layout)

	var header := HBoxContainer.new()
	header.add_theme_constant_override("separation", 12)
	layout.add_child(header)

	var logo := PanelContainer.new()
	var logo_style := _panel_style(ACCENT, 13)
	logo_style.set_content_margin_all(8)
	logo.add_theme_stylebox_override("panel", logo_style)
	header.add_child(logo)
	var logo_label := Label.new()
	logo_label.text = "T"
	logo_label.add_theme_font_size_override("font_size", 23)
	logo_label.add_theme_color_override("font_color", BG)
	logo.add_child(logo_label)

	var brand_box := VBoxContainer.new()
	brand_box.add_theme_constant_override("separation", 0)
	header.add_child(brand_box)
	var brand := Label.new()
	brand.text = "TATA GAME"
	brand.add_theme_font_size_override("font_size", 23)
	brand.add_theme_color_override("font_color", MAIN)
	brand_box.add_child(brand)
	var sub_brand := Label.new()
	sub_brand.text = "YOUR PERSONAL GAME HUB"
	sub_brand.add_theme_font_size_override("font_size", 10)
	sub_brand.add_theme_color_override("font_color", MUTED)
	brand_box.add_child(sub_brand)

	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(spacer)

	var status_pill := PanelContainer.new()
	var status_style := _panel_style(Color("#12382F"), 20)
	status_style.set_content_margin(SIDE_LEFT, 13)
	status_style.set_content_margin(SIDE_RIGHT, 13)
	status_style.set_content_margin(SIDE_TOP, 7)
	status_style.set_content_margin(SIDE_BOTTOM, 7)
	status_pill.add_theme_stylebox_override("panel", status_style)
	header.add_child(status_pill)
	var status := Label.new()
	status.text = "●  OFFLINE READY"
	status.add_theme_font_size_override("font_size", 12)
	status.add_theme_color_override("font_color", ACCENT)
	status_pill.add_child(status)

	var hero := PanelContainer.new()
	hero.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var hero_style := _panel_style(PANEL, 24)
	hero_style.set_content_margin(SIDE_LEFT, 30)
	hero_style.set_content_margin(SIDE_RIGHT, 30)
	hero_style.set_content_margin(SIDE_TOP, 24)
	hero_style.set_content_margin(SIDE_BOTTOM, 24)
	hero.add_theme_stylebox_override("panel", hero_style)
	layout.add_child(hero)

	var hero_row := HBoxContainer.new()
	hero_row.add_theme_constant_override("separation", 24)
	hero.add_child(hero_row)

	var hero_text := VBoxContainer.new()
	hero_text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hero_text.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	hero_text.add_theme_constant_override("separation", 10)
	hero_row.add_child(hero_text)

	var eyebrow := Label.new()
	eyebrow.text = "WELCOME TO YOUR ARCADE"
	eyebrow.add_theme_font_size_override("font_size", 12)
	eyebrow.add_theme_color_override("font_color", ACCENT)
	hero_text.add_child(eyebrow)

	var headline := Label.new()
	headline.text = "Petualangan dimulai\ndi sini."
	headline.add_theme_font_size_override("font_size", 38)
	headline.add_theme_color_override("font_color", MAIN)
	hero_text.add_child(headline)

	var intro := Label.new()
	intro.text = "Kumpulkan game favoritmu. Main kapan saja,\nlangsung dari perangkatmu."
	intro.add_theme_font_size_override("font_size", 15)
	intro.add_theme_color_override("font_color", MUTED)
	hero_text.add_child(intro)

	var cta_row := HBoxContainer.new()
	cta_row.add_theme_constant_override("separation", 12)
	hero_text.add_child(cta_row)
	var library_button := Button.new()
	library_button.text = "  BUKA GAME LIBRARY  〉"
	library_button.custom_minimum_size = Vector2(230, 48)
	_style_button(library_button, ACCENT, BG)
	library_button.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/library/library.tscn"))
	cta_row.add_child(library_button)

	var import_hint := Label.new()
	import_hint.text = "IMPORT & KELOLA GAME"
	import_hint.add_theme_font_size_override("font_size", 11)
	import_hint.add_theme_color_override("font_color", MUTED)
	cta_row.add_child(import_hint)

	var art := PanelContainer.new()
	art.custom_minimum_size = Vector2(300, 0)
	art.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var art_style := _panel_style(Color("#172D4A"), 20)
	art.add_theme_stylebox_override("panel", art_style)
	hero_row.add_child(art)
	var art_center := CenterContainer.new()
	art.add_child(art_center)
	var art_stack := VBoxContainer.new()
	art_stack.alignment = BoxContainer.ALIGNMENT_CENTER
	art_stack.add_theme_constant_override("separation", 2)
	art_center.add_child(art_stack)
	var gamepad := Label.new()
	gamepad.text = "⌁"
	gamepad.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	gamepad.add_theme_font_size_override("font_size", 88)
	gamepad.add_theme_color_override("font_color", ACCENT)
	art_stack.add_child(gamepad)
	var art_caption := Label.new()
	art_caption.text = "PLAY  •  EXPLORE  •  REPEAT"
	art_caption.add_theme_font_size_override("font_size", 11)
	art_caption.add_theme_color_override("font_color", MAIN)
	art_stack.add_child(art_caption)

	var section_header := HBoxContainer.new()
	layout.add_child(section_header)
	var section := Label.new()
	section.text = "JELAJAHI TATA GAME"
	section.add_theme_font_size_override("font_size", 14)
	section.add_theme_color_override("font_color", MAIN)
	section_header.add_child(section)
	var section_spacer := Control.new()
	section_spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	section_header.add_child(section_spacer)
	var note := Label.new()
	note.text = "DIBUAT UNTUK MODE LANDSCAPE"
	note.add_theme_font_size_override("font_size", 10)
	note.add_theme_color_override("font_color", MUTED)
	section_header.add_child(note)

	var features := HBoxContainer.new()
	features.add_theme_constant_override("separation", 12)
	layout.add_child(features)
	_add_feature(features, "01", "GAME LIBRARY", "Semua game terpasang dalam satu tempat.")
	_add_feature(features, "02", "IMPORT GAME", "Tambahkan paket ZIP atau TATA-GAME.")
	_add_feature(features, "03", "PLAY OFFLINE", "Game lokal siap dimainkan tanpa internet.")

	var footer := HBoxContainer.new()
	footer.add_theme_constant_override("separation", 8)
	layout.add_child(footer)
	var footer_text := Label.new()
	footer_text.text = "TATA GAME  •  ARCADE YOUR WAY"
	footer_text.add_theme_font_size_override("font_size", 10)
	footer_text.add_theme_color_override("font_color", MUTED)
	footer.add_child(footer_text)
	var footer_spacer := Control.new()
	footer_spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	footer.add_child(footer_spacer)
	var version := Label.new()
	version.text = "VERSION 0.1"
	version.add_theme_font_size_override("font_size", 10)
	version.add_theme_color_override("font_color", MUTED)
	footer.add_child(version)

func _add_feature(parent: HBoxContainer, number: String, title: String, description: String) -> void:
	var card := PanelContainer.new()
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var style := _panel_style(PANEL, 15)
	style.set_content_margin(SIDE_LEFT, 16)
	style.set_content_margin(SIDE_RIGHT, 16)
	style.set_content_margin(SIDE_TOP, 12)
	style.set_content_margin(SIDE_BOTTOM, 12)
	card.add_theme_stylebox_override("panel", style)
	parent.add_child(card)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 4)
	card.add_child(content)
	var index := Label.new()
	index.text = number
	index.add_theme_font_size_override("font_size", 11)
	index.add_theme_color_override("font_color", ACCENT)
	content.add_child(index)
	var heading := Label.new()
	heading.text = title
	heading.add_theme_font_size_override("font_size", 14)
	heading.add_theme_color_override("font_color", MAIN)
	content.add_child(heading)
	var detail := Label.new()
	detail.text = description
	detail.add_theme_font_size_override("font_size", 11)
	detail.add_theme_color_override("font_color", MUTED)
	content.add_child(detail)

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
	normal.set_corner_radius_all(12)
	normal.set_content_margin_all(10)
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
	button.add_theme_font_size_override("font_size", 13)
