extends Node2D

const AssetLibrary = preload("res://scripts/asset_library.gd")
# Latar tiap level memakai lapisan pemandangan parallax sesuai tema level.

const GRAVITY := 1450.0
const MOVE_SPEED := 330.0
const MOVE_ACCELERATION := 1900.0
const MOVE_FRICTION := 2300.0
const JUMP_BUFFER_DURATION := 0.14
const COYOTE_DURATION := 0.12
const JUMP_SPEED := -650.0
var world_color := Color("#101629")
var platform_color := Color("#344c70")
var coin_color := Color("#ffd166")
var accent_color := Color("#67d7a5")

var game_data: Dictionary = {}
var campaign_levels: Array = []
var current_level_title := ""
var player: CharacterBody2D
var hero_visual: Node2D
var animation_clock := 0.0
var facing_direction := 1.0
var shoot_cooldown := 0.0
var shoot_pose_time := 0.0
var touch_shoot := false
var score := 0
var total_coins := 0
var touch_left := false
var touch_right := false
var jump_requested := false
var finished := false
var hud_score: Label
var hud_message: Label
var hud_layer: CanvasLayer
var active_touches: Dictionary = {}
var jump_buffer_time := 0.0
var coyote_time := 0.0
var player_start_position := Vector2.ZERO
var checkpoint_position := Vector2.ZERO
var lives := 4
var damage_invulnerability_time := 0.0
var checkpoint_label: Label
var mission_target := 0
var mission_reward := 0
var mission_complete := false
var reward_earned := 0
var control_actions: Array = ["move", "jump"]
var shield_active := false
var boss_health_label: Label
var bonus_room_active := false
var bonus_room_coins := 0
var bonus_room_data: Dictionary = {}
var bonus_room_status_label: Label

func _ready() -> void:
	_load_level()

func _load_level() -> void:
	var game_id := GameManager.current_game_id
	if game_id.is_empty():
		_show_error("Tidak ada game yang dipilih.")
		return
	var manifest_path := "user://games/%s/manifest.json" % game_id
	var manifest_file := FileAccess.open(manifest_path, FileAccess.READ)
	if manifest_file == null:
		_show_error("Manifest game tidak ditemukan.")
		return
	var manifest_json := JSON.new()
	if manifest_json.parse(manifest_file.get_as_text()) != OK:
		_show_error("Manifest game rusak.")
		return
	control_actions = _resolve_control_actions(manifest_json.data)
	campaign_levels = manifest_json.data.get("levels", [])
	var level_path := str(manifest_json.data.get("entry_scene", ""))
	if not campaign_levels.is_empty():
		GameManager.current_level_index = clampi(GameManager.current_level_index, 0, campaign_levels.size() - 1)
		var level_info: Dictionary = campaign_levels[GameManager.current_level_index]
		level_path = str(level_info.get("scene", level_path))
		current_level_title = str(level_info.get("title", "Level %d" % (GameManager.current_level_index + 1)))
	else:
		current_level_title = "Level 1"
	var entry_file := "user://games/%s/%s" % [game_id, level_path]
	var data_file := FileAccess.open(entry_file, FileAccess.READ)
	if data_file == null:
		_show_error("Data level tidak ditemukan.")
		return
	var parsed := JSON.new()
	if parsed.parse(data_file.get_as_text()) != OK or not parsed.data is Dictionary:
		_show_error("Format level tidak valid.")
		return
	game_data = parsed.data
	_apply_world_theme(game_data.get("theme", {}))
	var mission: Dictionary = game_data.get("mission", {})
	if str(mission.get("type", "")) == "collect_coins":
		mission_target = clampi(int(mission.get("target", 0)), 0, 999)
		mission_reward = clampi(int(mission.get("reward", 0)), 0, 100000)
	control_actions = _resolve_control_actions(game_data, control_actions)
	_build_level()

func _resolve_control_actions(source: Dictionary, fallback: Array = ["move", "jump"]) -> Array:
	var raw_actions: Variant = source.get("controls", fallback)
	if not raw_actions is Array:
		return fallback.duplicate()
	var allowed := ["move", "jump", "fire"]
	var resolved: Array = []
	for action in raw_actions:
		var action_name := str(action).to_lower()
		if allowed.has(action_name) and not resolved.has(action_name):
			resolved.append(action_name)
	return resolved

func _build_level() -> void:
	var world_width := float(game_data.get("world_width", 2400))
	var world_height := float(game_data.get("world_height", 720))
	var spawn: Dictionary = game_data.get("player_start", {"x": 100, "y": 500})
	player = CharacterBody2D.new()
	player.name = "Player"
	player.position = Vector2(float(spawn.get("x", 100)), float(spawn.get("y", 500)))
	player_start_position = player.position
	checkpoint_position = player_start_position
	add_child(player)

	var collision := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(38, 72)
	collision.shape = shape
	player.add_child(collision)

	hero_visual = AssetLibrary.create_humanoid_2d(player, Color("#d9a078"), _get_equipped_character_outfit())

	var camera := Camera2D.new()
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 6.0
	# Geser area permainan ke atas agar karakter punya jarak dari kontrol bawah.
	camera.offset = Vector2(0, 96)
	camera.limit_left = 0
	camera.limit_top = 0
	var bonus_room: Dictionary = game_data.get("bonus_room", {})
	camera.limit_right = int(maxf(world_width, float(bonus_room.get("room_x", world_width)) + 760.0))
	camera.limit_bottom = int(world_height)
	player.add_child(camera)

	for platform in game_data.get("platforms", []):
		_add_platform(platform)
	for coin in game_data.get("coins", []):
		_add_coin(coin)
	for enemy in game_data.get("enemies", []):
		_add_enemy(enemy)
	for hazard in game_data.get("hazards", []):
		_add_hazard(hazard)
	for powerup in game_data.get("powerups", []):
		_add_powerup(powerup)
	if game_data.has("boss"):
		_add_boss(game_data.get("boss", {}))
	if game_data.has("bonus_room"):
		_add_bonus_room(game_data.get("bonus_room", {}))
	for checkpoint in game_data.get("checkpoints", []):
		_add_checkpoint(checkpoint)
	_add_goal(game_data.get("goal", {"x": world_width - 100, "y": 540}))
	total_coins = game_data.get("coins", []).size()
	_build_hud()
	queue_redraw()


func _get_equipped_character_outfit() -> Color:
	match GameManager.get_equipped_character_skin():
		"ocean":
			return Color("#2588ff")
		"forest":
			return Color("#36a66a")
		"royal":
			return Color("#9561d8")
		"sunset":
			return Color("#e77c45")
		_:
			return Color("#3976b8")

func _add_platform(data: Dictionary) -> void:
	var width := float(data.get("w", 120))
	var height := float(data.get("h", 28))
	var body := StaticBody2D.new()
	body.position = Vector2(float(data.get("x", 0)) + width / 2.0, float(data.get("y", 0)) + height / 2.0)
	add_child(body)
	var collision := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(width, height)
	collision.shape = shape
	body.add_child(collision)
	var visual := Polygon2D.new()
	visual.polygon = PackedVector2Array([
		Vector2(-width / 2, -height / 2), Vector2(width / 2, -height / 2),
		Vector2(width / 2, height / 2), Vector2(-width / 2, height / 2)
	])
	visual.color = platform_color
	body.add_child(visual)

func _add_coin(data: Dictionary) -> void:
	var coin := Area2D.new()
	coin.position = Vector2(float(data.get("x", 0)), float(data.get("y", 0)))
	coin.add_to_group("coins")
	add_child(coin)
	var collision := CollisionShape2D.new()
	var shape := CircleShape2D.new()
	shape.radius = 13
	collision.shape = shape
	coin.add_child(collision)
	var visual := Polygon2D.new()
	var points := PackedVector2Array()
	for i in range(12):
		var angle := TAU * float(i) / 12.0
		points.append(Vector2(cos(angle), sin(angle)) * 12.0)
	visual.polygon = points
	visual.color = coin_color
	coin.add_child(visual)
	coin.body_entered.connect(_on_coin_body_entered.bind(coin))


func _apply_world_theme(theme_data: Dictionary) -> void:
	world_color = Color.from_string(str(theme_data.get("background", "#101629")), "#101629")
	platform_color = Color.from_string(str(theme_data.get("platform", "#344c70")), "#344c70")
	coin_color = Color.from_string(str(theme_data.get("coin", "#ffd166")), "#ffd166")
	accent_color = Color.from_string(str(theme_data.get("accent", "#67d7a5")), "#67d7a5")

func _add_hazard(data: Dictionary) -> void:
	var hazard := Area2D.new()
	var width := float(data.get("w", 72.0))
	var height := float(data.get("h", 24.0))
	var hazard_x := float(data.get("x", 0.0))
	var hazard_y := float(data.get("y", 0.0))
	hazard.position = Vector2(hazard_x + width * 0.5, hazard_y + height * 0.5)
	hazard.add_to_group("hazards")
	add_child(hazard)

	# Area damage dibuat sedikit lebih kecil dari gambar duri agar pemain
	# tidak terkena sebelum benar-benar menyentuh bagian berbahaya.
	var collision := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(width * 0.82, height * 0.68)
	collision.shape = shape
	collision.position.y = height * 0.12
	hazard.add_child(collision)

	# Alas merah gelap dan duri merah-oranye dengan ujung kuning agar jelas.
	var base := Polygon2D.new()
	base.polygon = PackedVector2Array([
		Vector2(-width * 0.5, height * 0.5),
		Vector2(width * 0.5, height * 0.5),
		Vector2(width * 0.5, height * 0.18),
		Vector2(-width * 0.5, height * 0.18)
	])
	base.color = Color("#632f39")
	hazard.add_child(base)
	var spikes := Polygon2D.new()
	var points := PackedVector2Array()
	var count := maxi(2, int(width / 24.0))
	for i in range(count):
		var left := -width * 0.5 + width * float(i) / float(count)
		var right := -width * 0.5 + width * float(i + 1) / float(count)
		points.append(Vector2(left, height * 0.5))
		points.append(Vector2((left + right) * 0.5, -height * 0.5))
		points.append(Vector2(right, height * 0.5))
	spikes.polygon = points
	spikes.color = Color("#ff765e")
	hazard.add_child(spikes)

	# Papan peringatan ditempatkan sebelum jebakan, terlihat dari arah datang.
	var warning := Node2D.new()
	warning.position = Vector2(hazard_x - 46.0, hazard_y - 48.0)
	add_child(warning)
	var sign := Polygon2D.new()
	sign.polygon = PackedVector2Array([
		Vector2(0, -25), Vector2(25, 18), Vector2(-25, 18)
	])
	sign.color = Color("#ffd34e")
	warning.add_child(sign)
	var sign_inner := Polygon2D.new()
	sign_inner.polygon = PackedVector2Array([
		Vector2(0, -17), Vector2(17, 12), Vector2(-17, 12)
	])
	sign_inner.color = Color("#392f20")
	warning.add_child(sign_inner)
	var exclamation := Label.new()
	exclamation.text = "!"
	exclamation.position = Vector2(-7, -16)
	exclamation.add_theme_font_size_override("font_size", 25)
	exclamation.add_theme_color_override("font_color", Color("#fff2b0"))
	warning.add_child(exclamation)
	var warning_text := Label.new()
	warning_text.text = "AWAS! JEBAKAN"
	warning_text.position = Vector2(-62, -58)
	warning_text.add_theme_font_size_override("font_size", 14)
	warning_text.add_theme_color_override("font_color", Color("#ffe18a"))
	warning.add_child(warning_text)
	hazard.body_entered.connect(_on_hazard_entered)

func _on_hazard_entered(body: Node2D) -> void:
	if body == player and not finished:
		_lose_life()

func _add_bonus_room(data: Dictionary) -> void:
	bonus_room_data = data
	var room_x := float(data.get("room_x", 2800.0))
	var room_y := float(data.get("room_y", 160.0))
	var floor_y := room_y + 360.0
	var entrance := Area2D.new()
	entrance.name = "SecretEntrance"
	entrance.position = Vector2(float(data.get("entrance_x", 1100.0)), float(data.get("entrance_y", 590.0)))
	var entry_shape := CollisionShape2D.new()
	var entry_rect := RectangleShape2D.new()
	entry_rect.size = Vector2(58, 100)
	entry_shape.shape = entry_rect
	entrance.add_child(entry_shape)
	var rune := Polygon2D.new()
	rune.polygon = PackedVector2Array([Vector2(0,-42),Vector2(28,-18),Vector2(22,28),Vector2(0,44),Vector2(-22,28),Vector2(-28,-18)])
	rune.color = Color("#9d7bdf", 0.42)
	entrance.add_child(rune)
	var rune_core := Polygon2D.new()
	rune_core.polygon = PackedVector2Array([Vector2(0,-20),Vector2(13,0),Vector2(0,20),Vector2(-13,0)])
	rune_core.color = Color("#d9c5ff", 0.8)
	entrance.add_child(rune_core)
	add_child(entrance)
	entrance.body_entered.connect(_on_bonus_portal_entered.bind("enter"))
	var room_floor := {"x": room_x, "y": floor_y, "w": 620, "h": 40}
	_add_platform(room_floor)
	_add_platform({"x": room_x + 130, "y": floor_y - 105, "w": 130, "h": 18})
	_add_platform({"x": room_x + 350, "y": floor_y - 155, "w": 150, "h": 18})
	var room_title := Label.new()
	room_title.text = str(data.get("title", "RUANG RAHASIA"))
	room_title.position = Vector2(room_x + 120, room_y + 30)
	room_title.add_theme_font_size_override("font_size", 25)
	room_title.add_theme_color_override("font_color", Color("#e5d7ff"))
	add_child(room_title)
	for coin_data in data.get("coins", []):
		_add_bonus_coin({"x": room_x + float(coin_data.get("x", 100)), "y": room_y + float(coin_data.get("y", 300))})
	var exit_portal := Area2D.new()
	exit_portal.name = "BonusRoomExit"
	exit_portal.position = Vector2(room_x + 560, floor_y - 50)
	var exit_shape := CollisionShape2D.new()
	var exit_rect := RectangleShape2D.new()
	exit_rect.size = Vector2(54, 90)
	exit_shape.shape = exit_rect
	exit_portal.add_child(exit_shape)
	var exit_visual := Polygon2D.new()
	exit_visual.polygon = PackedVector2Array([Vector2(0,-42),Vector2(26,-18),Vector2(20,35),Vector2(-20,35),Vector2(-26,-18)])
	exit_visual.color = Color("#66e8d0", 0.78)
	exit_portal.add_child(exit_visual)
	add_child(exit_portal)
	exit_portal.body_entered.connect(_on_bonus_portal_entered.bind("exit"))

func _add_bonus_coin(data: Dictionary) -> void:
	var coin := Area2D.new()
	coin.position = Vector2(float(data.get("x", 0)), float(data.get("y", 0)))
	coin.add_to_group("bonus_room_coins")
	add_child(coin)
	var collision := CollisionShape2D.new()
	var shape := CircleShape2D.new()
	shape.radius = 13
	collision.shape = shape
	coin.add_child(collision)
	var visual := Polygon2D.new()
	visual.polygon = PackedVector2Array([Vector2(0,-14),Vector2(10,-5),Vector2(10,5),Vector2(0,14),Vector2(-10,5),Vector2(-10,-5)])
	visual.color = Color("#f4b6ff")
	coin.add_child(visual)
	coin.body_entered.connect(_on_bonus_coin_body_entered.bind(coin))

func _on_bonus_coin_body_entered(body: Node2D, coin: Area2D) -> void:
	if body != player or not is_instance_valid(coin):
		return
	bonus_room_coins += 1
	if bonus_room_status_label:
		bonus_room_status_label.text = "RUANG RAHASIA: %d KOIN" % bonus_room_coins
	coin.queue_free()

func _on_bonus_portal_entered(body: Node2D, direction: String) -> void:
	if body != player or finished:
		return
	if direction == "enter" and not bonus_room_active:
		bonus_room_active = true
		var room_x := float(bonus_room_data.get("room_x", 2800.0))
		var room_y := float(bonus_room_data.get("room_y", 160.0))
		player.global_position = Vector2(room_x + 70.0, room_y + 320.0)
		player.velocity = Vector2.ZERO
		if bonus_room_status_label:
			bonus_room_status_label.text = "RUANG BONUS: KUMPULKAN PERMATA, LALU CARI PINTU KELUAR"
	elif direction == "exit" and bonus_room_active:
		bonus_room_active = false
		var entrance_x := float(bonus_room_data.get("entrance_x", 1100.0))
		var entrance_y := float(bonus_room_data.get("entrance_y", 590.0))
		player.global_position = Vector2(entrance_x - 90.0, entrance_y - 45.0)
		player.velocity = Vector2.ZERO
		var target := int(bonus_room_data.get("target", 4))
		var reward := int(bonus_room_data.get("reward", 35))
		var earned := 0
		if bonus_room_coins >= target:
			earned = GameManager.claim_level_reward(GameManager.current_game_id, 100 + GameManager.current_level_index, reward)
		if bonus_room_status_label:
			bonus_room_status_label.text = "MISI RAHASIA SELESAI! +%d KOIN" % earned if earned > 0 else "KELUAR DARI RUANG RAHASIA: %d/%d PERMATA" % [bonus_room_coins, target]

func _add_powerup(data: Dictionary) -> void:
	var item := Area2D.new()
	item.position = Vector2(float(data.get("x", 0)), float(data.get("y", 0)))
	item.add_to_group("powerups")
	item.set_meta("kind", str(data.get("kind", "shield")))
	add_child(item)
	var collision := CollisionShape2D.new()
	var shape := CircleShape2D.new()
	shape.radius = 18.0
	collision.shape = shape
	item.add_child(collision)
	var visual := Polygon2D.new()
	var points := PackedVector2Array()
	for i in range(8):
		var angle := TAU * float(i) / 8.0
		points.append(Vector2(cos(angle), sin(angle)) * 17.0)
	visual.polygon = points
	visual.color = Color("#71f4e1")
	item.add_child(visual)
	item.body_entered.connect(_on_powerup_body_entered.bind(item))

func _on_powerup_body_entered(body: Node2D, item: Area2D) -> void:
	if body != player or not is_instance_valid(item):
		return
	if str(item.get_meta("kind", "shield")) == "shield":
		shield_active = true
		checkpoint_label.text = "SHIELD AKTIF  •  1x PERLINDUNGAN"
		checkpoint_label.add_theme_color_override("font_color", Color("#71f4e1"))
	item.queue_free()

func _add_boss(data: Dictionary) -> void:
	var boss := Area2D.new()
	boss.name = "LevelBoss"
	boss.position = Vector2(float(data.get("x", 3300)), float(data.get("y", 620)))
	boss.set_meta("hp", int(data.get("hp", 3)))
	boss.set_meta("left_bound", float(data.get("left", boss.position.x - 90.0)))
	boss.set_meta("right_bound", float(data.get("right", boss.position.x + 90.0)))
	boss.set_meta("speed", float(data.get("speed", 72.0)))
	boss.set_meta("direction", -1.0)
	boss.add_to_group("bosses")
	add_child(boss)
	var collision := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(76, 62)
	collision.shape = shape
	boss.add_child(collision)
	var body_visual := Polygon2D.new()
	body_visual.polygon = PackedVector2Array([Vector2(-38, -25), Vector2(-25, -39), Vector2(25, -39), Vector2(38, -25), Vector2(34, 29), Vector2(-34, 29)])
	body_visual.color = Color("#a34c83")
	boss.add_child(body_visual)
	for x in [-19.0, 7.0]:
		var eye := Polygon2D.new()
		eye.polygon = PackedVector2Array([Vector2(x, -18), Vector2(x + 12, -18), Vector2(x + 12, -6), Vector2(x, -6)])
		eye.color = Color("#fff2a6")
		boss.add_child(eye)
	boss.body_entered.connect(_on_boss_body_entered.bind(boss))
	if boss_health_label:
		boss_health_label.text = "BOSS: %d HP" % int(boss.get_meta("hp"))

func _on_boss_body_entered(body: Node2D, boss: Area2D) -> void:
	if body != player or not is_instance_valid(boss) or finished:
		return
	if player.velocity.y > 70.0 and player.global_position.y < boss.global_position.y - 18.0:
		var hp := int(boss.get_meta("hp", 3)) - 1
		boss.set_meta("hp", hp)
		player.velocity.y = JUMP_SPEED * 0.62
		if hp <= 0:
			boss.queue_free()
			if boss_health_label:
				boss_health_label.text = "BOSS DIKALAHKAN!"
		elif boss_health_label:
			boss_health_label.text = "BOSS: %d HP  •  LOMPATI LAGI!" % hp
	else:
		_lose_life()

func _add_enemy(data: Dictionary) -> void:
	var enemy := Area2D.new()
	enemy.position = Vector2(float(data.get("x", 0)), float(data.get("y", 0)))
	enemy.set_meta("left_bound", float(data.get("left", enemy.position.x - 70.0)))
	enemy.set_meta("right_bound", float(data.get("right", enemy.position.x + 70.0)))
	enemy.set_meta("speed", float(data.get("speed", 85.0)))
	enemy.set_meta("direction", -1.0)
	enemy.add_to_group("enemies")
	add_child(enemy)
	var collision := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(34, 30)
	collision.shape = shape
	enemy.add_child(collision)
	AssetLibrary.create_monster_2d(enemy)
	enemy.body_entered.connect(_on_enemy_body_entered.bind(enemy))

func _on_enemy_body_entered(body: Node2D, enemy: Area2D) -> void:
	if body != player or not is_instance_valid(enemy) or finished:
		return
	if player.velocity.y > 80.0 and player.global_position.y < enemy.global_position.y - 8.0:
		player.velocity.y = JUMP_SPEED * 0.48
		enemy.queue_free()
	else:
		_lose_life()

func _add_checkpoint(data: Dictionary) -> void:
	var checkpoint := Area2D.new()
	checkpoint.position = Vector2(float(data.get("x", 0)), float(data.get("y", 560)))
	checkpoint.add_to_group("checkpoints")
	add_child(checkpoint)
	var collision := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(34, 100)
	collision.shape = shape
	checkpoint.add_child(collision)
	var pole := Polygon2D.new()
	pole.polygon = PackedVector2Array([Vector2(-3, -48), Vector2(3, -48), Vector2(3, 48), Vector2(-3, 48)])
	pole.color = Color("#d8e5f2")
	checkpoint.add_child(pole)
	var flag := Polygon2D.new()
	flag.polygon = PackedVector2Array([Vector2(0, -46), Vector2(38, -34), Vector2(0, -22)])
	flag.color = Color("#ffb547")
	checkpoint.add_child(flag)
	checkpoint.body_entered.connect(_on_checkpoint_entered.bind(checkpoint))

func _on_checkpoint_entered(body: Node2D, checkpoint: Area2D) -> void:
	if body != player or not is_instance_valid(checkpoint):
		return
	checkpoint_position = checkpoint.global_position + Vector2(0, -42)
	checkpoint_label.text = "CHECKPOINT AKTIF"
	checkpoint_label.add_theme_color_override("font_color", Color("#7df0bd"))
	checkpoint.queue_free()

func _lose_life() -> void:
	if finished or damage_invulnerability_time > 0.0:
		return
	if shield_active:
		shield_active = false
		checkpoint_label.text = "SHIELD PECAH! KAMU TERLINDUNGI"
		checkpoint_label.add_theme_color_override("font_color", Color("#71f4e1"))
		player.velocity = Vector2(0, JUMP_SPEED * 0.45)
		return
	lives -= 1
	damage_invulnerability_time = 1.6
	if lives <= 0:
		_finish_level(false)
		return
	player.global_position = checkpoint_position
	player.velocity = Vector2.ZERO
	jump_buffer_time = 0.0
	coyote_time = 0.0
	checkpoint_label.text = "NYAWA: %d  •  DOMPET: %d" % [lives, GameManager.get_wallet_coins()]
	checkpoint_label.add_theme_color_override("font_color", Color("#ffcc75"))

func _add_goal(data: Dictionary) -> void:
	var goal := Area2D.new()
	goal.position = Vector2(float(data.get("x", 2200)), float(data.get("y", 540)))
	add_child(goal)
	var collision := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(42, 100)
	collision.shape = shape
	goal.add_child(collision)
	var flag := Polygon2D.new()
	flag.polygon = PackedVector2Array([Vector2(-4, -48), Vector2(44, -34), Vector2(-4, -18)])
	flag.color = Color("#ff6b6b")
	goal.add_child(flag)
	goal.body_entered.connect(_on_goal_entered)

func _build_hud() -> void:
	hud_layer = CanvasLayer.new()
	add_child(hud_layer)
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	hud_layer.add_child(root)

	hud_score = Label.new()
	hud_score.position = Vector2(28, 20)
	hud_score.text = "%s  •  LEVEL %d/%d  •  KOIN: 0/%d" % [current_level_title, GameManager.current_level_index + 1, maxi(campaign_levels.size(), 1), total_coins]
	hud_score.add_theme_font_size_override("font_size", 24)
	hud_score.add_theme_color_override("font_color", Color.WHITE)
	root.add_child(hud_score)
	checkpoint_label = Label.new()
	checkpoint_label.position = Vector2(28, 54)
	checkpoint_label.text = "NYAWA: %d" % lives
	checkpoint_label.add_theme_font_size_override("font_size", 16)
	checkpoint_label.add_theme_color_override("font_color", Color("#ffcc75"))
	root.add_child(checkpoint_label)
	if game_data.has("bonus_room"):
		bonus_room_status_label = Label.new()
		bonus_room_status_label.position = Vector2(28, 110)
		bonus_room_status_label.text = "TEMUKAN SIMBOL RAHASIA DI SEKITAR LEVEL"
		bonus_room_status_label.add_theme_font_size_override("font_size", 16)
		bonus_room_status_label.add_theme_color_override("font_color", Color("#d9c5ff"))
		root.add_child(bonus_room_status_label)
	if game_data.has("boss"):
		boss_health_label = Label.new()
		boss_health_label.position = Vector2(28, 82)
		boss_health_label.text = "BOSS MENUNGGU DI AKHIR LEVEL"
		boss_health_label.add_theme_font_size_override("font_size", 18)
		boss_health_label.add_theme_color_override("font_color", Color("#ff9fba"))
		root.add_child(boss_health_label)

	var back := Button.new()
	back.text = "KELUAR"
	_style_control_button(back, false, true)
	back.anchor_left = 1.0
	back.anchor_right = 1.0
	back.offset_left = -178.0
	back.offset_top = 18.0
	back.offset_right = -28.0
	back.offset_bottom = 66.0
	back.pressed.connect(_exit_game)
	root.add_child(back)

	var viewport_size := get_viewport_rect().size
	var button_size := clampf(viewport_size.y * 0.145, 76.0, 112.0)
	if control_actions.has("move"):
		var left_button := _make_touch_button(root, "◀", "left")
		_place_bottom_button(left_button, Vector2(24, -24), Vector2(button_size, button_size), false)
		var right_button := _make_touch_button(root, "▶", "right")
		_place_bottom_button(right_button, Vector2(24.0 + button_size + 12.0, -24), Vector2(button_size, button_size), false)
	if control_actions.has("fire"):
		var fire_button := _make_touch_button(root, "TEMBAK", "fire")
		_place_bottom_button(fire_button, Vector2(-button_size * 2.0 - 34.0, -24), Vector2(button_size * 1.35, button_size), true)
	if control_actions.has("jump"):
		var jump_button := _make_touch_button(root, "LOMPAT", "jump")
		var jump_width := button_size * (1.85 if not control_actions.has("fire") else 1.25)
		_place_bottom_button(jump_button, Vector2(-24, -24), Vector2(jump_width, button_size), true)

func _place_bottom_button(button: Control, margin: Vector2, size: Vector2, from_right: bool) -> void:
	button.anchor_top = 1.0
	button.anchor_bottom = 1.0
	if from_right:
		button.anchor_left = 1.0
		button.anchor_right = 1.0
		button.offset_left = margin.x - size.x
		button.offset_right = margin.x
	else:
		button.anchor_left = 0.0
		button.anchor_right = 0.0
		button.offset_left = margin.x
		button.offset_right = margin.x + size.x
	button.offset_top = margin.y - size.y
	button.offset_bottom = margin.y
	button.custom_minimum_size = size

func _make_touch_button(root: Control, caption: String, action: String) -> Button:
	var button := Button.new()
	button.text = caption
	_style_control_button(button, action == "jump", action == "jump")
	button.add_theme_font_size_override("font_size", 25 if action != "jump" else 19)
	button.button_down.connect(func():
		if action == "left": touch_left = true
		elif action == "right": touch_right = true
		elif action == "jump": jump_requested = true
		elif action == "fire": touch_shoot = true
	)
	button.button_up.connect(func():
		if action == "left": touch_left = false
		elif action == "right": touch_right = false
		elif action == "fire": touch_shoot = false
	)
	root.add_child(button)
	return button

func _style_control_button(button: Button, accent: bool = false, pill: bool = false) -> void:
	button.focus_mode = Control.FOCUS_NONE
	button.flat = false
	button.add_theme_color_override("font_color", Color("#ffffff"))
	button.add_theme_color_override("font_hover_color", Color("#ffffff"))
	button.add_theme_color_override("font_pressed_color", Color("#ffffff"))
	button.add_theme_color_override("font_outline_color", Color("#102033"))
	button.add_theme_constant_override("outline_size", 2)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#17324d") if not accent else Color("#087fca")
	normal.bg_color.a = 0.34
	normal.set_corner_radius_all(24 if pill else 48)
	normal.set_border_width_all(2)
	normal.border_color = Color("#8bc8ee", 0.62)
	normal.shadow_color = Color(0, 0, 0, 0.14)
	normal.shadow_size = 3
	normal.shadow_offset = Vector2(0, 2)
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#245477") if not accent else Color("#159eea")
	hover.bg_color.a = 0.48
	var pressed := normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color("#0b2034") if not accent else Color("#0565a5")
	pressed.bg_color.a = 0.62
	pressed.border_color = Color("#ffffff", 0.85)
	pressed.shadow_size = 1
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_stylebox_override("focus", hover)

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			var screen := get_viewport_rect().size
			var point: Vector2 = event.position
			var action := ""
			if point.y >= screen.y * 0.66:
				if point.x <= screen.x * 0.10:
					action = "left"
				elif point.x <= screen.x * 0.23:
					action = "right"
				elif point.x >= screen.x * 0.72:
					action = "jump"
			if not action.is_empty():
				active_touches[event.index] = action
		else:
			active_touches.erase(event.index)
		_refresh_touch_controls()

func _refresh_touch_controls() -> void:
	touch_left = false
	touch_right = false
	for action in active_touches.values():
		if action == "left": touch_left = true
		elif action == "right": touch_right = true
		elif action == "jump": jump_requested = true
		elif action == "fire": touch_shoot = true


func _update_hero_animation() -> void:
	if hero_visual == null or not is_instance_valid(hero_visual) or player == null:
		return
	var left_arm := hero_visual.get_node_or_null("LeftArm") as Node2D
	var right_arm := hero_visual.get_node_or_null("RightArm") as Node2D
	var left_leg := hero_visual.get_node_or_null("LeftLeg") as Node2D
	var right_leg := hero_visual.get_node_or_null("RightLeg") as Node2D
	var running := player.is_on_floor() and absf(player.velocity.x) > 35.0
	var airborne := not player.is_on_floor()
	shoot_pose_time = maxf(0.0, shoot_pose_time - get_physics_process_delta_time())
	var phase := animation_clock * (13.0 if running else 3.0)
	var swing := sin(phase) * (0.62 if running else 0.035)
	if left_leg: left_leg.rotation = swing if running else (0.25 if airborne else 0.0)
	if right_leg: right_leg.rotation = -swing if running else (-0.25 if airborne else 0.0)
	if left_arm: left_arm.rotation = -swing * 0.8 if running else (0.65 if airborne else 0.0)
	if right_arm: right_arm.rotation = (-1.15 * facing_direction) if shoot_pose_time > 0.0 else (swing * 0.8 if running else (-0.65 if airborne else 0.0))
	hero_visual.scale.y = 0.94 if airborne and player.velocity.y > 80.0 else (1.06 if airborne else 1.0)
	hero_visual.rotation = clampf(player.velocity.y / 1800.0, -0.16, 0.22) if airborne else 0.0
	hero_visual.scale.x = facing_direction


func _shoot_projectile() -> void:
	if shoot_cooldown > 0.0 or player == null or finished:
		return
	shoot_cooldown = 0.28
	shoot_pose_time = 0.16
	if hero_visual:
		var arm := hero_visual.get_node_or_null("RightArm") as Node2D
		if arm:
			arm.rotation = -1.15 if facing_direction > 0.0 else 1.15
	var shot := Node2D.new()
	shot.name = "HeroProjectile"
	shot.add_to_group("hero_projectiles")
	shot.global_position = player.global_position + Vector2(25.0 * facing_direction, -20.0)
	shot.set_meta("velocity", Vector2(760.0 * facing_direction, 0.0))
	var glow := Polygon2D.new()
	glow.polygon = PackedVector2Array([Vector2(-11, -4), Vector2(5, -4), Vector2(12, 0), Vector2(5, 4), Vector2(-11, 4)])
	glow.color = Color("#fff08a")
	shot.add_child(glow)
	add_child(shot)


func _update_projectiles(delta: float) -> void:
	for shot in get_tree().get_nodes_in_group("hero_projectiles"):
		if not is_instance_valid(shot):
			continue
		shot.position += shot.get_meta("velocity", Vector2.ZERO) * delta
		var hit := false
		for enemy in get_tree().get_nodes_in_group("enemies"):
			if is_instance_valid(enemy) and shot.global_position.distance_to(enemy.global_position) < 28.0:
				enemy.queue_free()
				hit = true
				break
		if hit or absf(shot.position.x - player.position.x) > 900.0:
			shot.queue_free()

func _physics_process(delta: float) -> void:
	for enemy in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(enemy):
			continue
		var direction := float(enemy.get_meta("direction", -1.0))
		enemy.position.x += direction * float(enemy.get_meta("speed", 85.0)) * delta
		if enemy.position.x < float(enemy.get_meta("left_bound", enemy.position.x - 1.0)):
			enemy.set_meta("direction", 1.0)
		elif enemy.position.x > float(enemy.get_meta("right_bound", enemy.position.x + 1.0)):
			enemy.set_meta("direction", -1.0)
	for boss in get_tree().get_nodes_in_group("bosses"):
		if not is_instance_valid(boss):
			continue
		var boss_direction := float(boss.get_meta("direction", -1.0))
		boss.position.x += boss_direction * float(boss.get_meta("speed", 72.0)) * delta
		if boss.position.x < float(boss.get_meta("left_bound", boss.position.x - 1.0)):
			boss.set_meta("direction", 1.0)
		elif boss.position.x > float(boss.get_meta("right_bound", boss.position.x + 1.0)):
			boss.set_meta("direction", -1.0)
	if player == null or finished:
		return
	animation_clock += delta
	damage_invulnerability_time = maxf(0.0, damage_invulnerability_time - delta)
	if hero_visual and is_instance_valid(hero_visual):
		hero_visual.modulate.a = 0.38 if damage_invulnerability_time > 0.0 and int(animation_clock * 12.0) % 2 == 0 else 1.0
	shoot_cooldown = maxf(0.0, shoot_cooldown - delta)
	_update_projectiles(delta)
	var direction := 0.0
	if control_actions.has("move"):
		if Input.is_key_pressed(KEY_LEFT) or Input.is_key_pressed(KEY_A) or touch_left:
			direction -= 1.0
		if Input.is_key_pressed(KEY_RIGHT) or Input.is_key_pressed(KEY_D) or touch_right:
			direction += 1.0
	if direction != 0.0:
		facing_direction = signf(direction)
	var target_speed := direction * MOVE_SPEED
	var horizontal_rate := MOVE_ACCELERATION if not is_zero_approx(direction) else MOVE_FRICTION
	player.velocity.x = move_toward(player.velocity.x, target_speed, horizontal_rate * delta)

	if player.is_on_floor():
		coyote_time = COYOTE_DURATION
	else:
		coyote_time = maxf(0.0, coyote_time - delta)
	if control_actions.has("jump") and (jump_requested or Input.is_key_pressed(KEY_SPACE) or Input.is_key_pressed(KEY_UP)):
		jump_buffer_time = JUMP_BUFFER_DURATION
	else:
		jump_buffer_time = maxf(0.0, jump_buffer_time - delta)
	if jump_buffer_time > 0.0 and coyote_time > 0.0:
		player.velocity.y = JUMP_SPEED
		jump_buffer_time = 0.0
		coyote_time = 0.0
	if not player.is_on_floor():
		player.velocity.y += GRAVITY * delta
	jump_requested = false
	player.move_and_slide()
	_update_hero_animation()
	if control_actions.has("fire") and (touch_shoot or Input.is_key_pressed(KEY_F)):
		_shoot_projectile()
	if player.position.y > 900:
		_lose_life()

func _on_coin_body_entered(body: Node2D, coin: Area2D) -> void:
	if body != player or not is_instance_valid(coin):
		return
	score += 1
	if mission_target > 0 and score >= mission_target:
		mission_complete = true
	hud_score.text = "%s  •  LEVEL %d/%d  •  KOIN: %d/%d" % [current_level_title, GameManager.current_level_index + 1, maxi(campaign_levels.size(), 1), score, total_coins]
	if mission_target > 0:
		checkpoint_label.text = "NYAWA: %d  •  MISI: %d/%d" % [lives, mini(score, mission_target), mission_target]
	coin.queue_free()

func _on_goal_entered(body: Node2D) -> void:
	if body != player:
		return
	if not get_tree().get_nodes_in_group("bosses").is_empty():
		if boss_health_label:
			boss_health_label.text = "KALAHKAN BOSS TERLEBIH DAHULU!"
		return
	_finish_level(true)

func _finish_level(won: bool) -> void:
	if finished:
		return
	finished = true
	var has_next := won and GameManager.current_level_index + 1 < campaign_levels.size()
	if won:
		GameManager.save_campaign_progress(GameManager.current_game_id, GameManager.current_level_index + (1 if has_next else 0), not has_next)
		if mission_complete and mission_reward > 0:
			reward_earned = GameManager.claim_level_reward(GameManager.current_game_id, GameManager.current_level_index, mission_reward)
	var panel := ColorRect.new()
	panel.color = Color(0.04, 0.07, 0.12, 0.94)
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	hud_layer.add_child(panel)
	var content := VBoxContainer.new()
	content.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	content.position = Vector2(-230, -115)
	content.custom_minimum_size = Vector2(460, 230)
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.add_theme_constant_override("separation", 14)
	panel.add_child(content)
	var message := Label.new()
	var mission_result := ""
	if mission_target > 0:
		if mission_complete:
			mission_result = "\nMISI SELESAI! +%d KOIN" % reward_earned if reward_earned > 0 else "\nMISI SELESAI! HADIAH SUDAH DIAMBIL"
		else:
			mission_result = "\nMisi: kumpulkan %d/%d koin" % [mini(score, mission_target), mission_target]
	if won:
		message.text = (("LEVEL %d SELESAI!\nKoin: %d / %d\nBersiap untuk tantangan berikutnya." % [GameManager.current_level_index + 1, score, total_coins]) if has_next else ("KAMPANYE SELESAI!\nKoin terakhir: %d / %d" % [score, total_coins])) + mission_result
	else:
		message.text = "COBA LAGI!\nKamu kehabisan nyawa. Ulangi level ini." + mission_result
	message.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message.add_theme_font_size_override("font_size", 27)
	message.add_theme_color_override("font_color", Color.WHITE)
	content.add_child(message)
	if has_next:
		var next_button := Button.new()
		next_button.text = "LEVEL BERIKUTNYA  ▶"
		next_button.custom_minimum_size = Vector2(300, 54)
		next_button.pressed.connect(_advance_level)
		content.add_child(next_button)
	elif won:
		var library_button := Button.new()
		library_button.text = "KEMBALI KE LIBRARY"
		library_button.custom_minimum_size = Vector2(300, 54)
		library_button.pressed.connect(_exit_game)
		content.add_child(library_button)
	else:
		var retry_button := Button.new()
		retry_button.text = "ULANGI LEVEL"
		retry_button.custom_minimum_size = Vector2(300, 54)
		retry_button.pressed.connect(_restart_level)
		content.add_child(retry_button)
	var back_button := Button.new()
	back_button.text = "KELUAR KE LIBRARY"
	back_button.custom_minimum_size = Vector2(300, 46)
	back_button.pressed.connect(_exit_game)
	content.add_child(back_button)

func _advance_level() -> void:
	GameManager.current_level_index += 1
	get_tree().reload_current_scene()

func _restart_level() -> void:
	get_tree().reload_current_scene()

func _exit_game() -> void:
	get_tree().change_scene_to_file("res://scenes/library/library.tscn")

func _show_error(message: String) -> void:
	var label := Label.new()
	label.text = message + "\nKembali ke Game Library."
	label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 28)
	add_child(label)
	var button := Button.new()
	button.text = "KEMBALI"
	button.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	button.position = Vector2(-70, -70)
	button.pressed.connect(_exit_game)
	add_child(button)

func _process(delta: float) -> void:
	scenery_clock += delta
	if player != null and (absf(player.velocity.x) > 0.5 or absf(player.velocity.y) > 0.5):
		queue_redraw()

func _draw() -> void:
	var width := float(game_data.get("world_width", 2400))
	var bonus_room: Dictionary = game_data.get("bonus_room", {})
	width = maxf(width, float(bonus_room.get("room_x", width)) + 760.0)
	var height := float(game_data.get("world_height", 720))
	draw_rect(Rect2(0, 0, width, height), world_color)
	var style := str(game_data.get("theme", {}).get("scenery", "meadow"))
	var travel := player.position.x if player != null else 0.0
	var far_shift := travel * 0.16
	var mid_shift := travel * 0.34
	var near_shift := travel * 0.58
	if style == "enchanted_forest":
		_draw_forest_scenery(width, height, far_shift, mid_shift, near_shift)
	elif style == "moon_ruins":
		_draw_ruins_scenery(width, height, far_shift, mid_shift, near_shift)
	else:
		_draw_meadow_scenery(width, height, far_shift, mid_shift, near_shift)

func _draw_meadow_scenery(width: float, height: float, far_shift: float, mid_shift: float, near_shift: float) -> void:
	# Langit siang, matahari lembut, awan besar dan bukit berlapis.
	draw_circle(Vector2(width * 0.76 - far_shift, height * 0.19), 54.0, Color("#fff3bd", 0.82))
	for i in range(-1, int(width / 780.0) + 3):
		var x := float(i) * 780.0 + 110.0 - far_shift
		var cloud_y := 105.0 + float((i * 37) % 75)
		var cloud := Color("#ffffff", 0.66)
		draw_circle(Vector2(x, cloud_y), 27.0, cloud)
		draw_circle(Vector2(x + 30, cloud_y - 12), 34.0, cloud)
		draw_circle(Vector2(x + 66, cloud_y), 25.0, cloud)
	for i in range(-1, int(width / 520.0) + 3):
		var x := float(i) * 520.0 - far_shift
		draw_colored_polygon(PackedVector2Array([Vector2(x - 100, height * 0.67), Vector2(x + 145, height * 0.40), Vector2(x + 390, height * 0.67)]), Color("#83c5a0", 0.42))
		draw_colored_polygon(PackedVector2Array([Vector2(x - 80, height * 0.74), Vector2(x + 190, height * 0.53), Vector2(x + 430, height * 0.74)]), Color("#579d78", 0.48))
	for i in range(-1, int(width / 430.0) + 3):
		var x := float(i) * 430.0 + 45.0 - mid_shift
		var trunk := Color("#795b43", 0.78)
		draw_rect(Rect2(x - 7, height * 0.48, 14, 115), trunk)
		draw_circle(Vector2(x, height * 0.47), 39.0, Color("#347c59", 0.82))
		draw_circle(Vector2(x - 24, height * 0.51), 25.0, Color("#4b9866", 0.86))
		draw_circle(Vector2(x + 25, height * 0.51), 27.0, Color("#438d60", 0.86))
	for i in range(-1, int(width / 190.0) + 3):
		var x := float(i) * 190.0 + 20.0 - near_shift
		draw_line(Vector2(x, height * 0.88), Vector2(x - 5, height * 0.84), Color("#c5e8a2", 0.52), 3.0)
		draw_line(Vector2(x + 5, height * 0.89), Vector2(x + 12, height * 0.84), Color("#e5f2b2", 0.48), 2.0)

func _draw_forest_scenery(width: float, height: float, far_shift: float, mid_shift: float, near_shift: float) -> void:
	# Hutan fantasi ungu dengan pepohonan tinggi, kabut dan jamur bercahaya.
	draw_circle(Vector2(width * 0.78 - far_shift, height * 0.20), 62.0, Color("#f4d9ff", 0.34))
	for i in range(-1, int(width / 640.0) + 3):
		var x := float(i) * 640.0 - far_shift
		draw_colored_polygon(PackedVector2Array([Vector2(x - 120, height * 0.70), Vector2(x + 170, height * 0.36), Vector2(x + 470, height * 0.70)]), Color("#8d72b2", 0.38))
		draw_colored_polygon(PackedVector2Array([Vector2(x - 90, height * 0.76), Vector2(x + 210, height * 0.52), Vector2(x + 500, height * 0.76)]), Color("#684f91", 0.54))
	for i in range(-1, int(width / 300.0) + 4):
		var x := float(i) * 300.0 + 35.0 - mid_shift
		draw_rect(Rect2(x - 13, height * 0.28, 26, height * 0.48), Color("#44385f", 0.86))
		draw_colored_polygon(PackedVector2Array([Vector2(x - 82, height * 0.42), Vector2(x, height * 0.12), Vector2(x + 82, height * 0.42)]), Color("#5b477f", 0.9))
		draw_colored_polygon(PackedVector2Array([Vector2(x - 67, height * 0.53), Vector2(x, height * 0.25), Vector2(x + 67, height * 0.53)]), Color("#8062a4", 0.88))
	for i in range(-1, int(width / 230.0) + 4):
		var x := float(i) * 230.0 + 55.0 - near_shift
		draw_line(Vector2(x, height * 0.88), Vector2(x - 4, height * 0.81), Color("#d9b8f3", 0.62), 3.0)
		draw_circle(Vector2(x + 18, height * 0.86), 7.0, Color("#d8a7f2", 0.72))
		draw_circle(Vector2(x + 18, height * 0.86), 3.0, Color("#fff0c4", 0.9))

func _draw_ruins_scenery(width: float, height: float, far_shift: float, mid_shift: float, near_shift: float) -> void:
	# Langit malam, bulan, gugusan bintang, pegunungan dan reruntuhan kuno.
	draw_circle(Vector2(width * 0.78 - far_shift, height * 0.19), 47.0, Color("#d9e9ff", 0.9))
	draw_circle(Vector2(width * 0.80 - far_shift, height * 0.16), 43.0, world_color)
	for i in range(22):
		var sx := fposmod(float(i) * 173.0 + 61.0 - far_shift, width + 220.0) - 70.0
		var sy := 45.0 + float((i * 47) % 240)
		draw_circle(Vector2(sx, sy), 2.0 if i % 3 == 0 else 1.2, Color("#d9eaff", 0.78))
	for i in range(-1, int(width / 560.0) + 3):
		var x := float(i) * 560.0 - far_shift
		draw_colored_polygon(PackedVector2Array([Vector2(x - 120, height * 0.72), Vector2(x + 145, height * 0.35), Vector2(x + 420, height * 0.72)]), Color("#354d79", 0.72))
		draw_colored_polygon(PackedVector2Array([Vector2(x - 70, height * 0.77), Vector2(x + 205, height * 0.51), Vector2(x + 470, height * 0.77)]), Color("#263e68", 0.82))
	for i in range(-1, int(width / 620.0) + 3):
		var x := float(i) * 620.0 + 150.0 - mid_shift
		draw_rect(Rect2(x, height * 0.47, 25, height * 0.28), Color("#52668a", 0.62))
		draw_rect(Rect2(x - 12, height * 0.44, 49, 13), Color("#8294b4", 0.7))
		draw_colored_polygon(PackedVector2Array([Vector2(x - 15, height * 0.44), Vector2(x + 12, height * 0.34), Vector2(x + 38, height * 0.44)]), Color("#647b9f", 0.68))
	for i in range(-1, int(width / 260.0) + 3):
		var x := float(i) * 260.0 + 35.0 - near_shift
		draw_line(Vector2(x, height * 0.91), Vector2(x + 7, height * 0.84), Color("#8fa7c9", 0.42), 3.0)
