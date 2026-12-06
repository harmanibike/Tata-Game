extends Node3D
## Single-player MOBA prototype: one human hero with AI allies and AI opponents.
const AssetLibrary = preload("res://scripts/asset_library.gd")

var match_data: Dictionary = {}
var player: Node3D
var camera: Camera3D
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
var blue_base_position := Vector3(0, 0, 36)
var red_base_position := Vector3(0, 0, -36)
var units: Array[Dictionary] = []
var towers: Array[Dictionary] = []
var lane_points := [-18.0, 0.0, 18.0]

func _ready() -> void:
	_load_match()

func _load_match() -> void:
	var path := "user://games/%s/%s" % [GameManager.current_game_id, "moba.json"]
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
	var env_node := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color("#8bb9d8")
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color.WHITE
	env.ambient_light_energy = 0.8
	env_node.environment = env
	add_child(env_node)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-55, -25, 0)
	sun.light_energy = 1.15
	add_child(sun)
	_add_box(Vector3(0, -0.6, 0), Vector3(92, 1, 92), Color("#477d4b"))
	# Three lanes with walkable paths and decorative jungle strips.
	for lane_x in lane_points:
		_add_box(Vector3(lane_x, -0.04, 0), Vector3(7.5, 0.12, 82), Color("#9b927a"))
		for z in range(-34, 36, 8):
			_add_box(Vector3(lane_x, 0.04, float(z)), Vector3(0.18, 0.025, 2.2), Color("#c9b994"))
	for x in [-10.0, 10.0]:
		for z in range(-24, 25, 12):
			_add_tree(Vector3(x, 0, float(z)))
	_add_base(true, Vector3(0, 0, 36))
	_add_base(false, Vector3(0, 0, -36))
	for lane_x in lane_points:
		_add_tower(true, Vector3(lane_x, 0, 23))
		_add_tower(true, Vector3(lane_x, 0, 11))
		_add_tower(false, Vector3(lane_x, 0, -23))
		_add_tower(false, Vector3(lane_x, 0, -11))
	player = AssetLibrary.create_humanoid_3d(self, Color("#d9a078"), Color("#2588bd"), GameManager.get_equipped_character_skin())
	player.name = "PlayerHero"
	player.position = Vector3(0, 0, 27)
	_add_health_bar(player, Color("#3bd18a"))

	camera = Camera3D.new()
	camera.name = "MobaCamera"
	camera.fov = 54
	camera.near = 0.1
	camera.far = 220.0
	camera.position = Vector3(0, 48, 42)
	add_child(camera)
	camera.look_at(Vector3(0, 0, 0), Vector3.UP)
	# Activate the camera after it enters the active scene tree.
	camera.make_current()

func _build_hud() -> void:
	hud = CanvasLayer.new()
	add_child(hud)
	var top := PanelContainer.new()
	top.position = Vector2(14, 12)
	top.custom_minimum_size = Vector2(360, 72)
	hud.add_child(top)
	var stack := VBoxContainer.new()
	top.add_child(stack)
	status_label = Label.new()
	status_label.text = "SOLO ARENA  •  HANCURKAN BASE LAWAN"
	stack.add_child(status_label)
	hp_label = Label.new()
	stack.add_child(hp_label)
	timer_label = Label.new()
	stack.add_child(timer_label)
	var move_hint := Label.new()
	move_hint.text = "GERAK: sentuh sisi kiri / WASD"
	move_hint.position = Vector2(18, -54)
	move_hint.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	move_hint.add_theme_color_override("font_color", Color.WHITE)
	hud.add_child(move_hint)
	_add_action_button("SERANG", Vector2(-330, -116), func(): _basic_attack())
	_add_action_button("SKILL 1", Vector2(-230, -116), func(): _cast_skill(0))
	_add_action_button("SKILL 2", Vector2(-130, -116), func(): _cast_skill(1))
	_add_action_button("ULTI", Vector2(-30, -116), func(): _cast_skill(2))
	_add_shop_button()
	_update_hud()

func _add_action_button(caption: String, offset: Vector2, action: Callable) -> void:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(88, 82)
	button.position = offset
	button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	button.pressed.connect(action)
	button.add_theme_font_size_override("font_size", 15)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#18314c")
	normal.border_color = Color("#66e4d0")
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(22)
	button.add_theme_stylebox_override("normal", normal)
	var pressed := normal.duplicate()
	pressed.bg_color = Color("#286b76")
	button.add_theme_stylebox_override("pressed", pressed)
	hud.add_child(button)

func _add_shop_button() -> void:
	var button := Button.new()
	button.text = "TOKO ITEM"
	button.position = Vector2(-150, 14)
	button.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	button.custom_minimum_size = Vector2(136, 48)
	button.pressed.connect(_open_item_shop)
	hud.add_child(button)

func _open_item_shop() -> void:
	var dialog := AcceptDialog.new()
	dialog.title = "TOKO ITEM  •  GOLD %d" % player_gold
	dialog.dialog_text = "Pilih peningkatan untuk hero. Setiap item hanya dibeli saat pertandingan."
	dialog.ok_button_text = "TUTUP"
	hud.add_child(dialog)
	var content := VBoxContainer.new()
	content.custom_minimum_size = Vector2(340, 180)
	dialog.add_child(content)
	_add_shop_item(content, "Pedang Baja", "Damage serangan +45", 100, 0)
	_add_shop_item(content, "Baju Zirah", "HP maksimum +300 dan armor +12", 120, 1)
	_add_shop_item(content, "Kristal Sihir", "Damage skill +80", 150, 2)
	dialog.popup_centered()

func _add_shop_item(parent: VBoxContainer, title: String, detail: String, price: int, kind: int) -> void:
	var row := HBoxContainer.new()
	parent.add_child(row)
	var label := Label.new()
	label.text = "%s  •  %s  •  %dG" % [title, detail, price]
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(label)
	var button := Button.new()
	button.text = "BELI"
	button.disabled = player_gold < price
	button.pressed.connect(func():
		if player_gold < price: return
		player_gold -= price
		if kind == 0: attack_bonus += 45.0
		elif kind == 1:
			player_max_hp += 300.0
			player_hp = minf(player_max_hp, player_hp + 300.0)
			armor_bonus += 12.0
		else: skill_bonus += 80.0
		dialog_refresh_shop()
	)
	row.add_child(button)

func dialog_refresh_shop() -> void:
	_update_hud()

func _spawn_initial_team() -> void:
	_spawn_unit(true, Vector3(-18, 0, 28), true)
	_spawn_unit(true, Vector3(18, 0, 28), true)
	_spawn_unit(true, Vector3(-18, 0, 31), false)
	_spawn_unit(false, Vector3(-18, 0, -28), true)
	_spawn_unit(false, Vector3(18, 0, -28), true)
	_spawn_unit(false, Vector3(-18, 0, -31), false)

func _spawn_unit(blue_team: bool, at: Vector3, is_hero: bool) -> void:
	var outfit := Color("#267ed0") if blue_team else Color("#c94b55")
	var skin := Color("#d9a078") if blue_team else Color("#b87d63")
	var actor := AssetLibrary.create_humanoid_3d(self, skin, outfit, "default")
	actor.position = at
	actor.scale = Vector3.ONE * (1.12 if is_hero else 0.82)
	var hp := 720.0 if is_hero else 280.0
	units.append({"node": actor, "blue": blue_team, "hero": is_hero, "hp": hp, "max_hp": hp, "attack": 0.0, "lane": -18.0 if at.x < -5 else (18.0 if at.x > 5 else 0.0)})

func _add_base(blue: bool, at: Vector3) -> void:
	var color := Color("#2588df") if blue else Color("#d94d58")
	_add_cylinder(at + Vector3(0, 1.8, 0), Vector2(2.8, 3.6), color)
	_add_sphere(at + Vector3(0, 4.0, 0), Vector3(1.0, 1.0, 1.0), Color("#f7d16a"))
	_add_label_3d(at + Vector3(0, 5.4, 0), "BASE SEKUTU" if blue else "BASE MUSUH", color)

func _add_tower(blue: bool, at: Vector3) -> void:
	var color := Color("#4c9ee8") if blue else Color("#e65d66")
	var tower := Node3D.new()
	tower.position = at
	add_child(tower)
	_add_cylinder_to(tower, Vector3(0, 1.0, 0), Vector2(0.9, 2.0), color)
	_add_sphere_to(tower, Vector3(0, 2.25, 0), Vector3(0.65, 0.65, 0.65), Color("#f5d77d"))
	towers.append({"node": tower, "blue": blue, "hp": 1200.0, "max_hp": 1200.0, "lane": at.x, "z": at.z, "attack": 0.0})

func _add_tree(at: Vector3) -> void:
	_add_cylinder(at + Vector3(0, 1.1, 0), Vector2(0.35, 2.2), Color("#70513a"))
	_add_sphere(at + Vector3(0, 3.0, 0), Vector3(1.8, 2.0, 1.8), Color("#34714b"))

func _add_health_bar(parent: Node3D, color: Color) -> void:
	var bar := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = Vector3(1.2, 0.09, 0.08)
	bar.mesh = mesh
	bar.position = Vector3(0, 2.45, 0)
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	bar.material_override = mat
	parent.add_child(bar)

func _add_label_3d(at: Vector3, value: String, color: Color) -> void:
	var label := Label3D.new()
	label.text = value
	label.position = at
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	label.font_size = 48
	label.modulate = color
	add_child(label)

func _add_box(at: Vector3, size: Vector3, color: Color) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	instance.position = at
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	instance.material_override = mat
	add_child(instance)

func _add_cylinder(at: Vector3, dimensions: Vector2, color: Color) -> void:
	_add_cylinder_to(self, at, dimensions, color)

func _add_cylinder_to(parent: Node3D, at: Vector3, dimensions: Vector2, color: Color) -> void:
	var mesh := CylinderMesh.new()
	mesh.top_radius = dimensions.x * 0.5
	mesh.bottom_radius = dimensions.x * 0.65
	mesh.height = dimensions.y
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	instance.position = at
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	instance.material_override = mat
	parent.add_child(instance)

func _add_sphere(at: Vector3, size: Vector3, color: Color) -> void:
	_add_sphere_to(self, at, size, color)

func _add_sphere_to(parent: Node3D, at: Vector3, size: Vector3, color: Color) -> void:
	var mesh := SphereMesh.new()
	mesh.radius = 0.5
	mesh.height = 1.0
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	instance.scale = size
	instance.position = at
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	instance.material_override = mat
	parent.add_child(instance)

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
			player.position = Vector3(0, 0, 27)
			player_invulnerable = 2.5
	_update_player(delta)
	_update_units(delta)
	_update_towers(delta)
	_update_waves(delta)
	_update_camera(delta)
	_update_hud()

func _update_player(delta: float) -> void:
	var direction := Vector3(move_vector.x, 0, move_vector.y)
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT): direction.x -= 1
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT): direction.x += 1
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP): direction.z -= 1
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN): direction.z += 1
	if direction.length() > 1: direction = direction.normalized()
	player.position += direction * 9.5 * delta
	player.position.x = clampf(player.position.x, -39, 39)
	player.position.z = clampf(player.position.z, -39, 39)
	if direction.length() > 0.05:
		player.rotation.y = atan2(direction.x, direction.z)
	if Input.is_key_pressed(KEY_SPACE) and attack_cooldown <= 0:
		_basic_attack()

func _update_units(delta: float) -> void:
	for unit in units:
		var actor: Node3D = unit["node"]
		if not is_instance_valid(actor):
			continue
		unit["attack"] = maxf(0.0, float(unit["attack"]) - delta)
		if not bool(unit["blue"]) and player_invulnerable <= 0.0 and player != null and actor.position.distance_to(player.position) < 5.0:
			if float(unit["attack"]) <= 0.0:
				player_hp -= maxf(8.0, (45.0 if unit["hero"] else 22.0) - armor_bonus)
				unit["attack"] = 1.1
				if player_hp <= 0.0:
					_player_died()
			continue
		var target := _nearest_enemy_on_lane(actor.position, bool(unit["blue"]), float(unit["lane"]))
		if target.is_empty():
			var enemy_base := Vector3(float(unit["lane"]), 0, -36) if bool(unit["blue"]) else Vector3(float(unit["lane"]), 0, 36)
			var advance := (enemy_base - actor.position).normalized()
			advance.y = 0
			if actor.position.distance_to(enemy_base) > 5.0:
				actor.position += advance * (2.0 if unit["hero"] else 1.35) * delta
			else:
				if float(unit["attack"]) <= 0:
					if bool(unit["blue"]): red_base_hp = maxf(0.0, red_base_hp - 55.0)
					else: blue_base_hp = maxf(0.0, blue_base_hp - 55.0)
					unit["attack"] = 1.5
			continue
		var target_node: Node3D = target["node"]
		var distance := actor.position.distance_to(target_node.position)
		if distance > 3.0:
			var step := (target_node.position - actor.position).normalized()
			step.y = 0
			actor.position += step * (2.8 if unit["hero"] else 2.0) * delta
			actor.rotation.y = atan2(step.x, step.z)
		elif float(unit["attack"]) <= 0:
			target["hp"] = float(target["hp"]) - (42.0 if unit["hero"] else 18.0)
			unit["attack"] = 1.25
			if float(target["hp"]) <= 0:
				_remove_unit(target)

func _nearest_enemy_tower(at: Vector3, max_distance: float) -> Dictionary:
	var best: Dictionary = {}
	var best_distance := max_distance
	for tower in towers:
		if bool(tower["blue"]) or not is_instance_valid(tower["node"]):
			continue
		var distance := at.distance_to(tower["node"].position)
		if distance < best_distance:
			best_distance = distance
			best = tower
	return best

func _all_enemy_towers_destroyed() -> bool:
	for tower in towers:
		if not bool(tower["blue"]):
			return false
	return true

func _update_towers(delta: float) -> void:
	for tower in towers:
		if not is_instance_valid(tower["node"]):
			continue
		tower["attack"] = maxf(0.0, float(tower["attack"]) - delta)
		if not bool(tower["blue"]) and player != null and player_invulnerable <= 0.0 and tower["node"].position.distance_to(player.position) <= 10.0:
			if float(tower["attack"]) <= 0.0:
				player_hp -= maxf(15.0, 85.0 - armor_bonus)
				tower["attack"] = 1.0
				if player_hp <= 0.0:
					_player_died()
			continue
		var target := _nearest_enemy_on_lane(tower["node"].position, bool(tower["blue"]), float(tower["lane"]))
		if not target.is_empty() and tower["node"].position.distance_to(target["node"].position) <= 10.0 and float(tower["attack"]) <= 0.0:
			target["hp"] = float(target["hp"]) - 65.0
			tower["attack"] = 1.0
			if float(target["hp"]) <= 0.0:
				_remove_unit(target)

func _player_died() -> void:
	if respawn_timer > 0.0 or match_over:
		return
	player_deaths += 1
	player_gold = maxi(0, player_gold - 50)
	player_hp = 0.0
	respawn_timer = 5.0
	player.position = Vector3(0, -20, 27)
	move_vector = Vector2.ZERO

func _nearest_enemy_on_lane(at: Vector3, blue_team: bool, lane_x: float) -> Dictionary:
	var best: Dictionary = {}
	var best_distance := 9999.0
	for unit in units:
		if bool(unit["blue"]) == blue_team or not is_instance_valid(unit["node"]):
			continue
		if absf(float(unit["lane"]) - lane_x) > 4.5:
			continue
		var distance := at.distance_to(unit["node"].position)
		if distance < best_distance:
			best_distance = distance
			best = unit
	return best

func _nearest_enemy(at: Vector3, blue_team: bool) -> Dictionary:
	var best: Dictionary = {}
	var best_distance := 9999.0
	for unit in units:
		if bool(unit["blue"]) == blue_team or not is_instance_valid(unit["node"]):
			continue
		var distance := at.distance_to(unit["node"].position)
		if distance < best_distance:
			best_distance = distance
			best = unit
	return best

func _remove_unit(unit: Dictionary) -> void:
	var actor: Node3D = unit["node"]
	if is_instance_valid(actor):
		actor.queue_free()
	units.erase(unit)
	player_xp += 35
	player_gold += 25
	if player_xp >= player_level * 100:
		player_xp -= player_level * 100
		player_level += 1
		player_max_hp += 120
		player_hp = player_max_hp

func _basic_attack() -> void:
	if match_over or attack_cooldown > 0:
		return
	attack_cooldown = 0.65
	var target := _nearest_enemy(player.position, true)
	if not target.is_empty() and player.position.distance_to(target["node"].position) <= 8.0:
		target["hp"] = float(target["hp"]) - (100.0 + player_level * 18.0 + attack_bonus)
		if float(target["hp"]) <= 0:
			_remove_unit(target)
		return
	var tower := _nearest_enemy_tower(player.position, 9.0)
	if not tower.is_empty():
		tower["hp"] = float(tower["hp"]) - (150.0 + player_level * 22.0)
		if float(tower["hp"]) <= 0.0:
			var tower_node: Node3D = tower["node"]
			if is_instance_valid(tower_node): tower_node.queue_free()
			towers.erase(tower)
			player_gold += 100
		return
	if _all_enemy_towers_destroyed() and player.position.distance_to(red_base_position) <= 11.0:
		red_base_hp = maxf(0.0, red_base_hp - (180.0 + player_level * 20.0))

func _cast_skill(index: int) -> void:
	if match_over or skill_cooldowns[index] > 0:
		return
	skill_cooldowns[index] = [6.0, 10.0, 24.0][index]
	var radius := [5.5, 7.0, 10.0][index]
	var damage := [150.0, 220.0, 420.0][index] + player_level * 20.0
	for unit in units.duplicate():
		if not bool(unit["blue"]) and is_instance_valid(unit["node"]) and player.position.distance_to(unit["node"].position) <= radius:
			unit["hp"] = float(unit["hp"]) - damage
			if float(unit["hp"]) <= 0:
				_remove_unit(unit)
	for tower in towers.duplicate():
		if not bool(tower["blue"]) and is_instance_valid(tower["node"]) and player.position.distance_to(tower["node"].position) <= radius:
			tower["hp"] = float(tower["hp"]) - damage * 0.45
			if float(tower["hp"]) <= 0.0:
				var tower_node: Node3D = tower["node"]
				if is_instance_valid(tower_node): tower_node.queue_free()
				towers.erase(tower)
	# A short burst marker communicates skill impact.
	_add_sphere(player.position + Vector3(0, 0.5, 0), Vector3(radius, 0.12, radius), [Color("#65dfff"), Color("#b17aff"), Color("#ffd36b")][index])

func _update_waves(delta: float) -> void:
	wave_timer -= delta
	if wave_timer > 0:
		return
	wave_timer = 14.0
	for lane_x in lane_points:
		_spawn_minion(true, Vector3(lane_x, 0, 31))
		_spawn_minion(false, Vector3(lane_x, 0, -31))

func _spawn_minion(blue: bool, at: Vector3) -> void:
	var color := Color("#3288d2") if blue else Color("#d84e59")
	var actor := Node3D.new()
	add_child(actor)
	actor.position = at
	_add_capsule_mesh(actor, Vector3(0, 0.85, 0), 0.22, 0.85, color)
	_add_sphere_to(actor, Vector3(0, 1.5, 0), Vector3(0.35, 0.35, 0.35), Color("#d9a078"))
	units.append({"node": actor, "blue": blue, "hero": false, "hp": 180.0, "max_hp": 180.0, "attack": 0.0, "lane": at.x})

func _add_capsule_mesh(parent: Node3D, at: Vector3, radius: float, height: float, color: Color) -> void:
	var mesh := CapsuleMesh.new()
	mesh.radius = radius
	mesh.height = height
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	instance.position = at
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	instance.material_override = mat
	parent.add_child(instance)

func _update_camera(delta: float) -> void:
	var desired := player.position + Vector3(0, 42, 36)
	camera.position = camera.position.lerp(desired, minf(1.0, delta * 3.5))
	camera.look_at(player.position + Vector3(0, 0, -2), Vector3.UP)

func _update_hud() -> void:
	hp_label.text = "HP %d/%d  •  LV %d  •  GOLD %d  •  MATI %d" % [int(player_hp), int(player_max_hp), player_level, player_gold, player_deaths]
	timer_label.text = ("HIDUP LAGI %.1fs  •  " % respawn_timer if respawn_timer > 0.0 else "") + "WAKTU %02d:%02d  •  BASE MUSUH %d%%" % [int(elapsed / 60), int(elapsed) % 60, int(red_base_hp / 50)]
	status_label.text = "SOLO ARENA  •  AI VS AI + KAMU"

func _input(event: InputEvent) -> void:
	if match_over:
		return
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
	# Show startup errors in screen space, even if the 3D camera failed.
	var error_layer := CanvasLayer.new()
	error_layer.layer = 100
	add_child(error_layer)
	var panel := ColorRect.new()
	panel.color = Color("#111827")
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	error_layer.add_child(panel)
	var message_label := Label.new()
	message_label.text = "TATA MOBA GAGAL DIMUAT\\n\\n" + message + "\\n\\nKembali ke koleksi lalu coba lagi."
	message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	message_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	message_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	message_label.add_theme_color_override("font_color", Color.WHITE)
	message_label.add_theme_font_size_override("font_size", 24)
	error_layer.add_child(message_label)
