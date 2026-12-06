extends Node2D
## Lightweight 2D top-down solo MOBA runtime.
const AssetLibrary = preload("res://scripts/asset_library.gd")

var match_data: Dictionary = {}
var player: Node2D
var camera: Camera2D
var hud: CanvasLayer
var status_label: Label
var hp_label: Label
var timer_label: Label
var player_hp := 1000.0
var player_max_hp := 1000.0
var player_level := 1
var player_xp := 0
var player_gold := 300
var attack_bonus := 0.0
var skill_bonus := 0.0
var armor_bonus := 0.0
var move_vector := Vector2.ZERO
var joystick_touch := -1
var attack_cooldown := 0.0
var skill_cooldowns := [0.0, 0.0, 0.0]
var elapsed := 0.0
var wave_timer := 8.0
var match_over := false
var respawn_timer := 0.0
var player_invulnerable := 0.0
var player_deaths := 0
var blue_base_hp := 5000.0
var red_base_hp := 5000.0
var units: Array[Dictionary] = []
var towers: Array[Dictionary] = []
var lane_points := [-260.0, 0.0, 260.0]
var world_root: Node2D

func _ready() -> void:
	_load_match()

func _load_match() -> void:
	var path := "user://games/%s/moba.json" % GameManager.current_game_id
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		_show_error("Data arena MOBA tidak ditemukan.")
		return
	var parsed := JSON.new()
	if parsed.parse(file.get_as_text()) != OK or not parsed.data is Dictionary:
		_show_error("Data arena MOBA tidak valid.")
		return
	match_data = parsed.data
	_build_arena()
	_build_hud()
	_spawn_initial_team()

func _build_arena() -> void:
	world_root = Node2D.new()
	world_root.name = "Arena2D"
	add_child(world_root)
	var ground := ColorRect.new()
	ground.position = Vector2(-780, -1050)
	ground.size = Vector2(1560, 2100)
	ground.color = Color("#386b48")
	world_root.add_child(ground)
	for lane_x in lane_points:
		var lane := ColorRect.new()
		lane.position = Vector2(lane_x - 54, -940)
		lane.size = Vector2(108, 1880)
		lane.color = Color("#a99c7d")
		world_root.add_child(lane)
		for y in range(-900, 901, 180):
			var mark := ColorRect.new()
			mark.position = Vector2(lane_x - 2, y)
			mark.size = Vector2(4, 68)
			mark.color = Color("#d8c9a5")
			world_root.add_child(mark)
	for x in [-430.0, 430.0]:
		for y in range(-650, 651, 220):
			_add_tree(Vector2(x, float(y)))
	_add_base(true, Vector2(0, 790))
	_add_base(false, Vector2(0, -790))
	for lane_x in lane_points:
		_add_tower(true, Vector2(lane_x, 520))
		_add_tower(true, Vector2(lane_x, 260))
		_add_tower(false, Vector2(lane_x, -520))
		_add_tower(false, Vector2(lane_x, -260))
	player = AssetLibrary.create_humanoid_2d(world_root, Color("#d9a078"), Color("#2588bd"))
	player.name = "PlayerHero"
	player.position = Vector2(0, 610)
	player.scale = Vector2(1.65, 1.65)
	_add_health_bar(player, Color("#42e59b"))
	camera = Camera2D.new()
	camera.name = "MobaCamera2D"
	camera.zoom = Vector2(0.82, 0.82)
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 7.0
	player.add_child(camera)
	camera.make_current()

func _build_hud() -> void:
	hud = CanvasLayer.new()
	add_child(hud)
	var top := PanelContainer.new()
	top.position = Vector2(14, 12)
	top.custom_minimum_size = Vector2(390, 78)
	hud.add_child(top)
	var stack := VBoxContainer.new()
	top.add_child(stack)
	status_label = Label.new()
	status_label.text = "TATA MOBA 2D  •  HANCURKAN BASE LAWAN"
	stack.add_child(status_label)
	hp_label = Label.new()
	stack.add_child(hp_label)
	timer_label = Label.new()
	stack.add_child(timer_label)
	var hint := Label.new()
	hint.text = "GERAK: joystick kiri / WASD"
	hint.position = Vector2(18, -40)
	hint.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	hint.add_theme_color_override("font_color", Color.WHITE)
	hud.add_child(hint)
	_add_action_button("SERANG", Vector2(-356, -104), func(): _basic_attack())
	_add_action_button("SKILL 1", Vector2(-266, -104), func(): _cast_skill(0))
	_add_action_button("SKILL 2", Vector2(-176, -104), func(): _cast_skill(1))
	_add_action_button("ULTI", Vector2(-86, -104), func(): _cast_skill(2))
	_add_shop_button()
	_update_hud()

func _add_action_button(caption: String, offset: Vector2, action: Callable) -> void:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(82, 76)
	button.position = offset
	button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	button.pressed.connect(action)
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#18314c")
	style.border_color = Color("#66e4d0")
	style.set_border_width_all(2)
	style.set_corner_radius_all(24)
	button.add_theme_stylebox_override("normal", style)
	hud.add_child(button)

func _add_shop_button() -> void:
	var button := Button.new()
	button.text = "TOKO ITEM"
	button.position = Vector2(-150, 14)
	button.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	button.custom_minimum_size = Vector2(136, 46)
	button.pressed.connect(_open_item_shop)
	hud.add_child(button)

func _open_item_shop() -> void:
	var dialog := AcceptDialog.new()
	dialog.title = "TOKO ITEM  •  GOLD %d" % player_gold
	dialog.dialog_text = "Pedang Baja +45 damage (100G)\nBaju Zirah +300 HP dan armor (120G)\nKristal Sihir +80 damage skill (150G)"
	dialog.ok_button_text = "TUTUP"
	hud.add_child(dialog)
	dialog.confirmed.connect(func(): pass)
	dialog.popup_centered()

func _spawn_initial_team() -> void:
	_spawn_unit(true, Vector2(-260, 610), true)
	_spawn_unit(true, Vector2(260, 610), true)
	_spawn_unit(true, Vector2(-260, 660), false)
	_spawn_unit(false, Vector2(-260, -610), true)
	_spawn_unit(false, Vector2(260, -610), true)
	_spawn_unit(false, Vector2(-260, -660), false)

func _spawn_unit(blue: bool, at: Vector2, is_hero: bool) -> void:
	var outfit := Color("#267ed0") if blue else Color("#c94b55")
	var skin := Color("#d9a078") if blue else Color("#b87d63")
	var actor := AssetLibrary.create_humanoid_2d(world_root, skin, outfit)
	actor.position = at
	actor.scale = Vector2.ONE * (1.42 if is_hero else 0.92)
	var hp := 720.0 if is_hero else 280.0
	_add_health_bar(actor, Color("#43d8ff") if blue else Color("#ff7777"))
	units.append({"node": actor, "blue": blue, "hero": is_hero, "hp": hp, "max_hp": hp, "attack": 0.0, "lane": -260.0 if at.x < -80 else (260.0 if at.x > 80 else 0.0)})

func _add_health_bar(parent: Node2D, color: Color) -> void:
	var bar := ColorRect.new()
	bar.position = Vector2(-23, -53)
	bar.size = Vector2(46, 5)
	bar.color = color
	parent.add_child(bar)

func _add_base(blue: bool, at: Vector2) -> void:
	var base := Node2D.new()
	base.position = at
	world_root.add_child(base)
	var color := Color("#2588df") if blue else Color("#d94d58")
	_add_circle(base, Vector2.ZERO, 48, color)
	_add_circle(base, Vector2.ZERO, 30, Color("#e8d28b"))
	_add_circle(base, Vector2.ZERO, 14, Color("#fff1b0"))
	_add_world_label(base, Vector2(-74, 76), "BASE SEKUTU" if blue else "BASE MUSUH", color)

func _add_tower(blue: bool, at: Vector2) -> void:
	var tower := Node2D.new()
	tower.position = at
	world_root.add_child(tower)
	var color := Color("#4c9ee8") if blue else Color("#e65d66")
	_add_circle(tower, Vector2(0, 8), 29, Color("#29384a"))
	_add_circle(tower, Vector2.ZERO, 23, color)
	_add_circle(tower, Vector2.ZERO, 10, Color("#ffe18b"))
	towers.append({"node": tower, "blue": blue, "hp": 1200.0, "max_hp": 1200.0, "lane": at.x, "attack": 0.0})

func _add_tree(at: Vector2) -> void:
	var tree := Node2D.new()
	tree.position = at
	world_root.add_child(tree)
	_add_circle(tree, Vector2(0, 8), 30, Color("#61452f"))
	_add_circle(tree, Vector2(0, -18), 48, Color("#285d3e"))
	_add_circle(tree, Vector2(-17, -30), 25, Color("#39794c"))

func _add_circle(parent: Node2D, at: Vector2, radius: float, color: Color) -> void:
	var shape := Polygon2D.new()
	var points := PackedVector2Array()
	for i in range(32):
		var angle := TAU * float(i) / 32.0
		points.append(Vector2(cos(angle), sin(angle)) * radius)
	shape.polygon = points
	shape.position = at
	shape.color = color
	parent.add_child(shape)

func _add_world_label(parent: Node2D, at: Vector2, value: String, color: Color) -> void:
	var label := Label.new()
	label.position = at
	label.text = value
	label.add_theme_color_override("font_color", color)
	label.add_theme_font_size_override("font_size", 22)
	parent.add_child(label)

func _process(delta: float) -> void:
	if match_over or player == null:
		return
	if red_base_hp <= 0: _finish_match(true)
	elif blue_base_hp <= 0: _finish_match(false)
	if match_over: return
	elapsed += delta
	attack_cooldown = maxf(0.0, attack_cooldown - delta)
	for i in range(skill_cooldowns.size()):
		skill_cooldowns[i] = maxf(0.0, skill_cooldowns[i] - delta)
	player_invulnerable = maxf(0.0, player_invulnerable - delta)
	if respawn_timer > 0.0:
		respawn_timer = maxf(0.0, respawn_timer - delta)
		if respawn_timer == 0.0:
			player_hp = player_max_hp
			player.position = Vector2(0, 610)
			player_invulnerable = 2.5
	_update_player(delta)
	_update_units(delta)
	_update_towers(delta)
	_update_waves(delta)
	_update_hud()

func _update_player(delta: float) -> void:
	var direction := move_vector
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT): direction.x -= 1
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT): direction.x += 1
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP): direction.y -= 1
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN): direction.y += 1
	if direction.length() > 1: direction = direction.normalized()
	player.position += direction * 300.0 * delta
	player.position.x = clampf(player.position.x, -700, 700)
	player.position.y = clampf(player.position.y, -950, 950)
	if direction.length() > 0.05:
		player.rotation = direction.angle() + PI / 2.0
	if Input.is_key_pressed(KEY_SPACE) and attack_cooldown <= 0:
		_basic_attack()

func _update_units(delta: float) -> void:
	for unit in units:
		var actor: Node2D = unit["node"]
		if not is_instance_valid(actor): continue
		unit["attack"] = maxf(0.0, float(unit["attack"]) - delta)
		if not bool(unit["blue"]) and player_invulnerable <= 0 and actor.position.distance_to(player.position) < 90:
			if float(unit["attack"]) <= 0:
				player_hp -= maxf(8.0, (45.0 if unit["hero"] else 22.0) - armor_bonus)
				unit["attack"] = 1.1
				if player_hp <= 0: _player_died()
			continue
		var target := _nearest_enemy_on_lane(actor.position, bool(unit["blue"]), float(unit["lane"]))
		if target.is_empty():
			var enemy_base := Vector2(float(unit["lane"]), -790 if bool(unit["blue"]) else 790)
			var step := (enemy_base - actor.position).normalized()
			if actor.position.distance_to(enemy_base) > 75:
				actor.position += step * (105.0 if unit["hero"] else 78.0) * delta
			elif float(unit["attack"]) <= 0:
				if bool(unit["blue"]): red_base_hp = maxf(0.0, red_base_hp - 55)
				else: blue_base_hp = maxf(0.0, blue_base_hp - 55)
				unit["attack"] = 1.5
			continue
		var target_node: Node2D = target["node"]
		var distance := actor.position.distance_to(target_node.position)
		if distance > 62:
			var step := (target_node.position - actor.position).normalized()
			actor.position += step * (165.0 if unit["hero"] else 120.0) * delta
			actor.rotation = step.angle() + PI / 2.0
		elif float(unit["attack"]) <= 0:
			target["hp"] = float(target["hp"]) - (42 if unit["hero"] else 18)
			unit["attack"] = 1.25
			if float(target["hp"]) <= 0: _remove_unit(target)

func _nearest_enemy_on_lane(at: Vector2, blue: bool, lane_x: float) -> Dictionary:
	var best: Dictionary = {}
	var best_distance := 99999.0
	for unit in units:
		if bool(unit["blue"]) == blue or not is_instance_valid(unit["node"]): continue
		if absf(float(unit["lane"]) - lane_x) > 75: continue
		var distance: float = at.distance_to(unit["node"].position)
		if distance < best_distance:
			best_distance = distance
			best = unit
	return best

func _nearest_enemy(at: Vector2, blue: bool) -> Dictionary:
	var best: Dictionary = {}
	var best_distance := 99999.0
	for unit in units:
		if bool(unit["blue"]) == blue or not is_instance_valid(unit["node"]): continue
		var distance: float = at.distance_to(unit["node"].position)
		if distance < best_distance:
			best_distance = distance
			best = unit
	return best

func _nearest_enemy_tower(at: Vector2, max_distance: float) -> Dictionary:
	var best: Dictionary = {}
	var best_distance := max_distance
	for tower in towers:
		if bool(tower["blue"]) or not is_instance_valid(tower["node"]): continue
		var distance: float = at.distance_to(tower["node"].position)
		if distance < best_distance:
			best_distance = distance
			best = tower
	return best

func _all_enemy_towers_destroyed() -> bool:
	for tower in towers:
		if not bool(tower["blue"]): return false
	return true

func _update_towers(delta: float) -> void:
	for tower in towers:
		if not is_instance_valid(tower["node"]): continue
		tower["attack"] = maxf(0.0, float(tower["attack"]) - delta)
		if not bool(tower["blue"]) and player_invulnerable <= 0 and tower["node"].position.distance_to(player.position) <= 145:
			if float(tower["attack"]) <= 0:
				player_hp -= maxf(15.0, 85.0 - armor_bonus)
				tower["attack"] = 1.0
				if player_hp <= 0: _player_died()
			continue
		var target := _nearest_enemy_on_lane(tower["node"].position, bool(tower["blue"]), float(tower["lane"]))
		if not target.is_empty() and tower["node"].position.distance_to(target["node"].position) <= 145 and float(tower["attack"]) <= 0:
			target["hp"] = float(target["hp"]) - 65
			tower["attack"] = 1.0
			if float(target["hp"]) <= 0: _remove_unit(target)

func _player_died() -> void:
	if respawn_timer > 0 or match_over: return
	player_deaths += 1
	player_gold = maxi(0, player_gold - 50)
	player_hp = 0
	respawn_timer = 5
	player.position = Vector2(0, 1300)
	move_vector = Vector2.ZERO

func _remove_unit(unit: Dictionary) -> void:
	var actor: Node2D = unit["node"]
	if is_instance_valid(actor): actor.queue_free()
	units.erase(unit)
	player_xp += 35
	player_gold += 25
	if player_xp >= player_level * 100:
		player_xp -= player_level * 100
		player_level += 1
		player_max_hp += 120
		player_hp = player_max_hp

func _basic_attack() -> void:
	if match_over or attack_cooldown > 0: return
	attack_cooldown = 0.65
	var target := _nearest_enemy(player.position, true)
	if not target.is_empty() and player.position.distance_to(target["node"].position) <= 250:
		target["hp"] = float(target["hp"]) - (100 + player_level * 18 + attack_bonus)
		if float(target["hp"]) <= 0: _remove_unit(target)
		return
	var tower := _nearest_enemy_tower(player.position, 260)
	if not tower.is_empty():
		tower["hp"] = float(tower["hp"]) - (150 + player_level * 22)
		if float(tower["hp"]) <= 0:
			var node: Node2D = tower["node"]
			if is_instance_valid(node): node.queue_free()
			towers.erase(tower)
			player_gold += 100
		return
	if _all_enemy_towers_destroyed() and player.position.distance_to(Vector2(0, -790)) <= 300:
		red_base_hp = maxf(0, red_base_hp - (180 + player_level * 20))

func _cast_skill(index: int) -> void:
	if match_over or skill_cooldowns[index] > 0: return
	skill_cooldowns[index] = [6.0, 10.0, 24.0][index]
	var radius := [190.0, 245.0, 340.0][index]
	var damage := [150.0, 220.0, 420.0][index] + player_level * 20 + skill_bonus
	for unit in units.duplicate():
		if not bool(unit["blue"]) and is_instance_valid(unit["node"]) and player.position.distance_to(unit["node"].position) <= radius:
			unit["hp"] = float(unit["hp"]) - damage
			if float(unit["hp"]) <= 0: _remove_unit(unit)
	for tower in towers.duplicate():
		if not bool(tower["blue"]) and is_instance_valid(tower["node"]) and player.position.distance_to(tower["node"].position) <= radius:
			tower["hp"] = float(tower["hp"]) - damage * 0.45
			if float(tower["hp"]) <= 0:
				var node: Node2D = tower["node"]
				if is_instance_valid(node): node.queue_free()
				towers.erase(tower)
	var effect := Node2D.new()
	effect.position = player.position
	world_root.add_child(effect)
	_add_circle(effect, Vector2.ZERO, radius, Color(0.35, 0.8, 1.0, 0.22))
	get_tree().create_timer(0.35).timeout.connect(effect.queue_free)

func _update_waves(delta: float) -> void:
	wave_timer -= delta
	if wave_timer > 0: return
	wave_timer = 14
	for lane_x in lane_points:
		_spawn_minion(true, Vector2(lane_x, 660))
		_spawn_minion(false, Vector2(lane_x, -660))

func _spawn_minion(blue: bool, at: Vector2) -> void:
	var actor := AssetLibrary.create_humanoid_2d(world_root, Color("#d9a078"), Color("#3288d2") if blue else Color("#d84e59"))
	actor.position = at
	actor.scale = Vector2(0.8, 0.8)
	units.append({"node": actor, "blue": blue, "hero": false, "hp": 180.0, "max_hp": 180.0, "attack": 0.0, "lane": at.x})

func _update_hud() -> void:
	hp_label.text = "HP %d/%d  •  LV %d  •  GOLD %d  •  MATI %d" % [int(player_hp), int(player_max_hp), player_level, player_gold, player_deaths]
	timer_label.text = ("HIDUP LAGI %.1fs  •  " % respawn_timer if respawn_timer > 0 else "") + "WAKTU %02d:%02d  •  BASE MUSUH %d%%" % [int(elapsed / 60), int(elapsed) % 60, int(red_base_hp / 50)]
	status_label.text = "TATA MOBA 2D  •  SOLO VS AI"

func _input(event: InputEvent) -> void:
	if match_over: return
	if event is InputEventScreenTouch:
		if event.pressed and event.position.x < get_viewport().get_visible_rect().size.x * 0.48:
			joystick_touch = event.index
			_set_move_from_position(event.position)
		elif not event.pressed and event.index == joystick_touch:
			joystick_touch = -1
			move_vector = Vector2.ZERO
	elif event is InputEventScreenDrag and event.index == joystick_touch:
		_set_move_from_position(event.position)

func _set_move_from_position(position: Vector2) -> void:
	var size := get_viewport().get_visible_rect().size
	var center := Vector2(size.x * 0.22, size.y * 0.78)
	move_vector = ((position - center) / 85.0).limit_length(1.0)

func _finish_match(victory: bool) -> void:
	if match_over: return
	match_over = true
	var panel := ColorRect.new()
	panel.color = Color(0.02, 0.05, 0.1, 0.94)
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	hud.add_child(panel)
	var result := Label.new()
	result.text = "KEMENANGAN! BASE LAWAN HANCUR" if victory else "KALAH! BASE TIMMU HANCUR"
	result.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	result.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	result.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	result.add_theme_font_size_override("font_size", 30)
	result.add_theme_color_override("font_color", Color.WHITE)
	panel.add_child(result)
	var back := Button.new()
	back.text = "KEMBALI KE LIBRARY"
	back.custom_minimum_size = Vector2(260, 56)
	back.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	back.position = Vector2(-130, -34)
	back.pressed.connect(_exit_match)
	panel.add_child(back)

func _exit_match() -> void:
	get_tree().change_scene_to_file("res://scenes/library/library.tscn")

func _show_error(message: String) -> void:
	var layer := CanvasLayer.new()
	layer.layer = 100
	add_child(layer)
	var panel := ColorRect.new()
	panel.color = Color("#111827")
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.add_child(panel)
	var label := Label.new()
	label.text = "TATA MOBA GAGAL DIMUAT\n\n" + message
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	label.add_theme_color_override("font_color", Color.WHITE)
	label.add_theme_font_size_override("font_size", 24)
	layer.add_child(label)
