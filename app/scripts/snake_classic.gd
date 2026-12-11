extends Node2D

const COLS := 24
const ROWS := 16
const CELL := 25.0
const BOARD_ORIGIN := Vector2(340.0, 145.0)
const STEP_TIME := 0.14

var snake: Array[Vector2i] = []
var food := Vector2i(12, 8)
var direction := Vector2i.RIGHT
var next_direction := Vector2i.RIGHT
var elapsed := 0.0
var score := 0
var paused := false
var game_over := false
var score_label: Label
var message_label: Label
var pause_button: Button

func _ready() -> void:
	_reset_game()
	_build_hud()
	queue_redraw()

func _reset_game() -> void:
	snake = [Vector2i(8, 8), Vector2i(7, 8), Vector2i(6, 8)]
	food = Vector2i(15, 8)
	direction = Vector2i.RIGHT
	next_direction = Vector2i.RIGHT
	elapsed = 0.0
	score = 0
	paused = false
	game_over = false
	_update_hud()
	queue_redraw()

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.add_child(root)

	var title := Label.new()
	title.text = "TATA RETRO  /  SNAKE CLASSIC"
	title.position = Vector2(30, 20)
	title.add_theme_font_size_override("font_size", 27)
	title.add_theme_color_override("font_color", Color("#e8f4ff"))
	root.add_child(title)

	score_label = Label.new()
	score_label.position = Vector2(30, 62)
	score_label.add_theme_font_size_override("font_size", 20)
	score_label.add_theme_color_override("font_color", Color("#ffd166"))
	root.add_child(score_label)

	message_label = Label.new()
	message_label.position = Vector2(520, 75)
	message_label.size = Vector2(500, 44)
	message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message_label.add_theme_font_size_override("font_size", 21)
	message_label.add_theme_color_override("font_color", Color("#ffda79"))
	root.add_child(message_label)

	pause_button = _make_button(root, "JEDA", Vector2(1090, 22), Vector2(150, 52), _toggle_pause)
	_make_button(root, "ATAS", Vector2(105, 500), Vector2(92, 58), func(): _set_direction(Vector2i.UP))
	_make_button(root, "KIRI", Vector2(8, 565), Vector2(92, 58), func(): _set_direction(Vector2i.LEFT))
	_make_button(root, "BAWAH", Vector2(105, 565), Vector2(92, 58), func(): _set_direction(Vector2i.DOWN))
	_make_button(root, "KANAN", Vector2(202, 565), Vector2(92, 58), func(): _set_direction(Vector2i.RIGHT))
	_make_button(root, "ULANG", Vector2(1090, 88), Vector2(150, 52), _reset_game)
	_make_button(root, "KEMBALI", Vector2(1090, 154), Vector2(150, 52), _exit_game)
	_update_hud()

func _make_button(parent: Control, caption: String, pos: Vector2, button_size: Vector2, action: Callable) -> Button:
	var button := Button.new()
	button.text = caption
	button.position = pos
	button.size = button_size
	button.add_theme_font_size_override("font_size", 17)
	button.add_theme_color_override("font_color", Color("#f4f7ff"))
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#253653")
	normal.set_corner_radius_all(12)
	normal.set_border_width_all(1)
	normal.border_color = Color("#54749b")
	button.add_theme_stylebox_override("normal", normal)
	var pressed := normal.duplicate()
	pressed.bg_color = Color("#3d638e")
	button.add_theme_stylebox_override("pressed", pressed)
	button.pressed.connect(action)
	parent.add_child(button)
	return button

func _set_direction(value: Vector2i) -> void:
	if value + direction != Vector2i.ZERO:
		next_direction = value

func _toggle_pause() -> void:
	if game_over:
		return
	paused = not paused
	_update_hud()

func _exit_game() -> void:
	get_tree().change_scene_to_file("res://scenes/library/library.tscn")

func _process(delta: float) -> void:
	if paused or game_over:
		return
	elapsed += delta
	if elapsed >= STEP_TIME:
		elapsed = 0.0
		_step_game()
	if score_label != null:
		queue_redraw()

func _step_game() -> void:
	direction = next_direction
	var head: Vector2i = snake[0] + direction
	if head.x < 0 or head.x >= COLS or head.y < 0 or head.y >= ROWS:
		_end_game()
		return
	var eating := head == food
	var check_length := snake.size() if eating else snake.size() - 1
	for index in range(check_length):
		if snake[index] == head:
			_end_game()
			return
	snake.push_front(head)
	if eating:
		score += 10
		_spawn_food()
	else:
		snake.pop_back()
	_update_hud()
	queue_redraw()

func _spawn_food() -> void:
	var attempts := 0
	while attempts < 500:
		var candidate := Vector2i(randi_range(0, COLS - 1), randi_range(0, ROWS - 1))
		if not snake.has(candidate):
			food = candidate
			return
		attempts += 1
	_end_game()

func _end_game() -> void:
	game_over = true
	paused = false
	_update_hud()
	queue_redraw()

func _update_hud() -> void:
	if score_label == null:
		return
	score_label.text = "SKOR: %d" % score
	if game_over:
		message_label.text = "GAME OVER  •  Tekan ULANG untuk bermain lagi"
		pause_button.text = "JEDA"
	elif paused:
		message_label.text = "DIJEDA"
		pause_button.text = "LANJUT"
	else:
		message_label.text = "Makan titik kuning, jangan menabrak!"
		pause_button.text = "JEDA"

func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_UP, KEY_W:
				_set_direction(Vector2i.UP)
			KEY_DOWN, KEY_S:
				_set_direction(Vector2i.DOWN)
			KEY_LEFT, KEY_A:
				_set_direction(Vector2i.LEFT)
			KEY_RIGHT, KEY_D:
				_set_direction(Vector2i.RIGHT)
			KEY_SPACE:
				_toggle_pause()
			KEY_ENTER:
				if game_over:
					_reset_game()

func _draw() -> void:
	var board_size := Vector2(COLS * CELL, ROWS * CELL)
	draw_rect(Rect2(BOARD_ORIGIN - Vector2(8, 8), board_size + Vector2(16, 16)), Color("#18263b"), true)
	draw_rect(Rect2(BOARD_ORIGIN, board_size), Color("#0b1422"), true)
	for x in range(COLS + 1):
		var px := BOARD_ORIGIN.x + float(x) * CELL
		draw_line(Vector2(px, BOARD_ORIGIN.y), Vector2(px, BOARD_ORIGIN.y + board_size.y), Color("#1a2a40"), 1.0)
	for y in range(ROWS + 1):
		var py := BOARD_ORIGIN.y + float(y) * CELL
		draw_line(Vector2(BOARD_ORIGIN.x, py), Vector2(BOARD_ORIGIN.x + board_size.x, py), Color("#1a2a40"), 1.0)
	_draw_cell(food, Color("#ffd166"), 5.0)
	for index in range(snake.size()):
		var segment_color := Color("#6ee7a8") if index == 0 else Color("#35a879")
		_draw_cell(snake[index], segment_color, 3.0)

func _draw_cell(cell: Vector2i, color: Color, inset: float) -> void:
	var pos := BOARD_ORIGIN + Vector2(cell.x * CELL, cell.y * CELL)
	draw_rect(Rect2(pos + Vector2(inset, inset), Vector2(CELL - inset * 2.0, CELL - inset * 2.0)), color, true)
