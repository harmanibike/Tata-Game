extends Node3D

const AssetLibrary = preload("res://scripts/asset_library.gd")
## Built-in lightweight 3D runtime for declarative .tata-game packages.

const SAVE_DIR := "user://saves"
var game_data: Dictionary = {}
var campaign_levels: Array = []
var current_level_title := ""
var game_title := "CITY DRIVER 3D"
var motorcycle_mode := false
var motorcycle_visual: Node3D
var road_width := 12.0
var race_position_label: Label
var race_elapsed := 0.0
var finished := false
var car: CharacterBody3D
var camera: Camera3D
var speed := 0.0
var throttle := false
var braking := false
var steer_left := false
var steer_right := false
var quality_level := 0
var speed_label: Label
var quality_button: Button
var world_environment: Environment
var active_touches: Dictionary = {}
var road_length := 520.0
var max_speed := 34.0
var checkpoint_z := 8.0
var checkpoint_x := 0.0
var crashes_remaining := 3
var route_status_label: Label
var mission_target := 0
var mission_progress := 0
var mission_reward := 0
var mission_complete := false
var mission_reward_earned := 0
var mission_title := ""
var startup_status_label: Label
var startup_overlay: CanvasLayer

func _ready() -> void:
	# Show a visible boot marker immediately. If this marker never appears,
	# the failure is before this runtime scene/script is entered.
	_show_startup_overlay()
	# Wait until the scene is fully attached to the active viewport before
	# creating the 3D world.
	call_deferred("_load_game")

func _show_startup_overlay() -> void:
	startup_overlay = CanvasLayer.new()
	startup_overlay.layer = 100
	add_child(startup_overlay)
	var panel := PanelContainer.new()
	panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	panel.offset_left = -260.0
	panel.offset_top = -54.0
	panel.offset_right = 260.0
	panel.offset_bottom = 54.0
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#101d30")
	style.set_corner_radius_all(16)
	style.set_border_width_all(2)
	style.border_color = Color("#69f0d1")
	style.set_content_margin_all(20)
	panel.add_theme_stylebox_override("panel", style)
	startup_overlay.add_child(panel)
	var label := Label.new()
	label.text = "TATA GAME\\nRUNTIME 3D DIMULAI..."
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 24)
	label.add_theme_color_override("font_color", Color.WHITE)
	panel.add_child(label)

func _load_game() -> void:
	var game_id := GameManager.current_game_id
	if game_id.is_empty():
		_show_error("Tidak ada game yang dipilih.")
		return
	var manifest_file := FileAccess.open("user://games/%s/manifest.json" % game_id, FileAccess.READ)
	if manifest_file == null:
		_show_error("Manifest game tidak ditemukan.")
		return
	var manifest_json := JSON.new()
	if manifest_json.parse(manifest_file.get_as_text()) != OK or not manifest_json.data is Dictionary:
		_show_error("Manifest game tidak valid.")
		return
	game_title = str(manifest_json.data.get("title", "TATA GAME")).to_upper()
	campaign_levels = manifest_json.data.get("levels", [])
	var level_path := str(manifest_json.data.get("entry_scene", ""))
	if not campaign_levels.is_empty():
		GameManager.current_level_index = clampi(GameManager.current_level_index, 0, campaign_levels.size() - 1)
		var level_info: Dictionary = campaign_levels[GameManager.current_level_index]
		level_path = str(level_info.get("scene", level_path))
		current_level_title = str(level_info.get("title", "Level %d" % (GameManager.current_level_index + 1)))
	else:
		current_level_title = "Level 1"
	var data_path := "user://games/%s/%s" % [game_id, level_path]
	var data_file := FileAccess.open(data_path, FileAccess.READ)
	if data_file == null:
		_show_error("Data game tidak ditemukan.")
		return
	var parsed := JSON.new()
	if parsed.parse(data_file.get_as_text()) != OK or not parsed.data is Dictionary:
		_show_error("Format data game tidak valid.")
		return
	game_data = parsed.data
	var mission: Dictionary = game_data.get("mission", {})
	if str(mission.get("type", "")) == "pass_checkpoints":
		mission_target = maxi(1, int(mission.get("target", 1)))
		mission_reward = maxi(0, int(mission.get("reward", 0)))
		mission_title = str(mission.get("title", "Lewati checkpoint"))
	motorcycle_mode = str(game_data.get("vehicle_type", "")) == "motorcycle"
	road_length = float(game_data.get("road_length", 520.0))
	road_width = float(game_data.get("road_width", 12.0))
	max_speed = float(game_data.get("max_speed", 34.0))
	quality_level = clampi(int(game_data.get("default_quality", 0)), 0, 2)
	# Build the HUD first so a rendering/setup failure never leaves a completely
	# blank screen; the player can still see the exit control and status text.
	_build_hud()
	if startup_status_label != null:
		startup_status_label.text = "MENYIAPKAN DUNIA 3D..."
	# Let Android present the HUD before the procedural world is constructed.
	await get_tree().process_frame
	_build_world()
	if car == null or camera == null or not is_instance_valid(camera):
		_show_error("Dunia 3D gagal disiapkan. Kembali ke koleksi lalu coba lagi.")
		return
	camera.near = 0.05
	camera.far = 2000.0
	call_deferred("_activate_runtime_camera")

func _activate_runtime_camera() -> void:
	if not is_instance_valid(camera) or not camera.is_inside_tree():
		_show_error("Kamera 3D tidak masuk ke scene. Periksa log perangkat.")
		return
	camera.make_current()
	if not camera.is_current():
		_show_error("Kamera 3D tidak aktif. Periksa kompatibilitas grafis perangkat.")
		return
	if startup_status_label != null:
		startup_status_label.text = "DUNIA SIAP — MULAI BERKENDARA"

func _build_world() -> void:
	var environment := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color("#8fc5e8")
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("#ffffff")
	env.ambient_light_energy = 0.55
	world_environment = env
	environment.environment = env
	add_child(environment)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48.0, -28.0, 0.0)
	sun.light_energy = 1.0
	sun.shadow_enabled = quality_level > 0
	add_child(sun)

	_add_box(Vector3(0, -0.7, -road_length * 0.5), Vector3(100, 1, road_length + 80), Color("#5d9b54"), true)
	_add_box(Vector3(0, -0.12, -road_length * 0.5), Vector3(road_width, 0.2, road_length + 40), Color("#30343b"), false)
	_add_box(Vector3(-road_width * 0.5 + 0.15, 0.0, -road_length * 0.5), Vector3(0.18, 0.12, road_length + 40), Color("#f4f0d0"), false)
	_add_box(Vector3(road_width * 0.5 - 0.15, 0.0, -road_length * 0.5), Vector3(0.18, 0.12, road_length + 40), Color("#f4f0d0"), false)
	for z in range(-10, -int(road_length), -18):
		_add_box(Vector3(0, 0.015, float(z)), Vector3(0.16, 0.04, 7), Color("#f6d66b"), false)
	_add_box(Vector3(-7.2, 0.7, -road_length * 0.5), Vector3(0.45, 1.4, road_length + 40), Color("#aab4bd"), true)
	_add_box(Vector3(7.2, 0.7, -road_length * 0.5), Vector3(0.45, 1.4, road_length + 40), Color("#aab4bd"), true)

	var rng := RandomNumberGenerator.new()
	rng.seed = int(game_data.get("city_seed", 2026))
	var world_type := str(game_data.get("world", "low_poly_city"))
	if world_type == "race_circuit":
		_add_race_gate(-18.0, false)
		_add_race_gate(-road_length + 10.0, true)
		for z in range(-32, -int(road_length), -42):
			for side in [-1.0, 1.0]:
				_add_box(Vector3(float(side) * 9.0, 0.28, float(z)), Vector3(3.0, 0.55, 18.0), Color("#e7eaf0"), false)
				_add_box(Vector3(float(side) * 9.0, 0.58, float(z)), Vector3(3.0, 0.12, 1.0), Color("#e84c55"), false)
				_add_box(Vector3(float(side) * 15.0, 1.6, float(z)), Vector3(0.7, 3.2, 18.0), Color("#9ba9b6"), true)
				for row in range(3):
					_add_box(Vector3(float(side) * (17.0 + float(row) * 0.55), 2.3 + float(row) * 0.65, float(z)), Vector3(0.5, 0.18, 16.0), [Color("#df4c58"), Color("#f1bd4b"), Color("#387bc2")][row], false)
	elif world_type == "low_poly_city":
		for z in range(-24, -int(road_length), -24):
			for side in [-1.0, 1.0]:
				var width := rng.randf_range(5.0, 9.0)
				var depth := rng.randf_range(7.0, 13.0)
				var height := rng.randf_range(5.0, 22.0)
				var x: float = float(side) * rng.randf_range(12.0, 20.0)
				var colors: Array[Color] = [Color("#d7a77b"), Color("#8da6bd"), Color("#c8c5a9"), Color("#a6b89a")]
				var color: Color = colors[rng.randi_range(0, 3)]
				_add_box(Vector3(x, height * 0.5, float(z)), Vector3(width, height, depth), color, true)
	
	elif world_type == "coastal_highway":
		_add_box(Vector3(-25.0, -0.25, -road_length * 0.5), Vector3(24.0, 0.15, road_length + 50.0), Color("#4aabd0"), false)
		_add_box(Vector3(25.0, -0.25, -road_length * 0.5), Vector3(24.0, 0.15, road_length + 50.0), Color("#4aabd0"), false)
		_add_box(Vector3(-9.0, -0.15, -road_length * 0.5), Vector3(2.5, 0.18, road_length + 50.0), Color("#d9c18b"), false)
		_add_box(Vector3(9.0, -0.15, -road_length * 0.5), Vector3(2.5, 0.18, road_length + 50.0), Color("#d9c18b"), false)
		for z in range(-45, -int(road_length), -70):
			_add_scenery_hill(Vector3(-18.0, 1.0, float(z)), Vector3(7.0, 2.5, 9.0), Color("#6eae76"))
			_add_scenery_hill(Vector3(18.0, 1.0, float(z) - 24.0), Vector3(7.0, 2.5, 9.0), Color("#78b77e"))
	elif world_type == "mountain_pass":
		for z in range(-35, -int(road_length), -48):
			var ridge_height := rng.randf_range(9.0, 20.0)
			_add_scenery_hill(Vector3(-18.0, ridge_height * 0.35, float(z)), Vector3(10.0, ridge_height, 15.0), Color("#71858a"))
			_add_scenery_hill(Vector3(18.0, ridge_height * 0.4, float(z) - 18.0), Vector3(11.0, ridge_height * 1.1, 16.0), Color("#87999a"))

	# Reusable full-body characters from the shared Asset Library.
	var skin_tones: Array[Color] = [Color("#d9a078"), Color("#8b5e45"), Color("#efc6a2")]
	var outfits: Array[Color] = [Color("#3976b8"), Color("#b94c4c"), Color("#477b58")]
	var selected_style := GameManager.get_equipped_character_skin()
	var selected_outfit := _get_equipped_character_outfit_3d()
	for index in range(6):
		var side := -1.0 if index % 2 == 0 else 1.0
		var pedestrian_style := selected_style if index == 0 else "default"
		var pedestrian_outfit := selected_outfit if index == 0 else outfits[index % outfits.size()]
		var pedestrian := AssetLibrary.create_humanoid_3d(self, skin_tones[index % skin_tones.size()], pedestrian_outfit, pedestrian_style)
		pedestrian.position = Vector3(side * 8.5, 0.0, -48.0 - float(index) * 62.0)

	var roadside_dog := AssetLibrary.create_animal_3d(self, Color("#b77a45"))
	roadside_dog.position = Vector3(9.0, 0.0, -28.0)
	for hazard in game_data.get("hazards", []):
		_add_road_hazard(hazard)
	for checkpoint in game_data.get("checkpoints", []):
		_add_road_checkpoint(checkpoint)

	car = CharacterBody3D.new()
	car.name = "PlayerMotorcycle" if motorcycle_mode else "PlayerCar"
	car.position = Vector3(0, 0.8, 8)
	add_child(car)
	var body_shape := CollisionShape3D.new()
	var box_shape := BoxShape3D.new()
	box_shape.size = Vector3(0.9, 1.35, 2.35) if motorcycle_mode else Vector3(1.65, 0.9, 3.0)
	body_shape.shape = box_shape
	body_shape.position.y = 0.45 if motorcycle_mode else 0.35
	car.add_child(body_shape)
	if motorcycle_mode:
		motorcycle_visual = _add_motorcycle_visual(car, Color("#e34f4f"), true)
		_add_ai_racers()
	else:
		_add_car_visual(car)

	camera = Camera3D.new()
	camera.name = "PlayerFollowCamera"
	camera.fov = 74.0 if motorcycle_mode else 70.0
	add_child(camera)
	camera.global_position = car.global_position + (Vector3(0, 4.4, 8.6) if motorcycle_mode else Vector3(0, 5.2, 10.5))
	camera.look_at(car.global_position + (Vector3(0, 1.0, -4.0) if motorcycle_mode else Vector3(0, -0.5, -3.5)), Vector3.UP)
	camera.make_current()


func _get_equipped_character_outfit_3d() -> Color:
	match GameManager.get_equipped_character_skin():
		"ocean":
			return Color("#2588bd")
		"forest":
			return Color("#36865a")
		"royal":
			return Color("#7651a8")
		"sunset":
			return Color("#d87943")
		_:
			return Color("#3976b8")

func _get_equipped_car_paint() -> Color:
	match GameManager.get_equipped_car_color():
		"blue":
			return Color("#2588ff")
		"green":
			return Color("#36c979")
		"gold":
			return Color("#e5b83e")
		"purple":
			return Color("#9b68df")
		_:
			return Color("#e34f4f")

func _add_race_gate(z_position: float, finish_line: bool) -> void:
	var gate := Node3D.new()
	gate.position = Vector3(0.0, 0.0, z_position)
	add_child(gate)
	var frame_material := _material(Color("#dce4ec"))
	for side in [-1.0, 1.0]:
		var post := MeshInstance3D.new()
		var post_mesh := BoxMesh.new()
		post_mesh.size = Vector3(0.42, 5.0, 0.42)
		post.mesh = post_mesh
		post.position = Vector3(float(side) * (road_width * 0.5 - 0.35), 2.5, 0.0)
		post.material_override = frame_material
		gate.add_child(post)
	var beam := MeshInstance3D.new()
	var beam_mesh := BoxMesh.new()
	beam_mesh.size = Vector3(road_width, 0.62, 0.5)
	beam.mesh = beam_mesh
	beam.position = Vector3(0.0, 4.7, 0.0)
	beam.material_override = _material(Color("#e84d54") if finish_line else Color("#287fc0"))
	gate.add_child(beam)
	if finish_line:
		for tile in range(14):
			var stripe := MeshInstance3D.new()
			var stripe_mesh := BoxMesh.new()
			stripe_mesh.size = Vector3(road_width / 14.0, 0.035, 1.8)
			stripe.mesh = stripe_mesh
			stripe.position = Vector3(-road_width * 0.5 + road_width / 28.0 + float(tile) * road_width / 14.0, 0.015, 0.0)
			stripe.material_override = _material(Color("#ffffff") if tile % 2 == 0 else Color("#252a31"))
			gate.add_child(stripe)
	var sign := Label3D.new()
	sign.text = "FINISH" if finish_line else "START"
	sign.font_size = 64
	sign.position = Vector3(0.0, 5.5, 0.0)
	sign.modulate = Color("#fff4d6")
	gate.add_child(sign)

func _update_race_hud() -> void:
	if race_position_label == null:
		return
	var position := 1
	for racer in get_tree().get_nodes_in_group("ai_racers"):
		if is_instance_valid(racer) and racer.global_position.z < car.global_position.z:
			position += 1
	var minutes := int(race_elapsed / 60.0)
	var seconds := int(fmod(race_elapsed, 60.0))
	race_position_label.text = "POSISI %d/5  •  WAKTU %02d:%02d" % [position, minutes, seconds]
	race_position_label.add_theme_color_override("font_color", Color("#7df0bd") if position == 1 else Color("#ffffff"))

func _add_motorcycle_visual(parent: Node3D, paint: Color, with_rider: bool) -> Node3D:
	var bike := Node3D.new()
	bike.name = "MotorcycleVisual"
	parent.add_child(bike)
	var dark := _material(Color("#20252d"))
	var frame := _material(Color("#c5cbd2"))
	var accent := _material(paint)
	for z in [-1.05, 1.0]:
		var wheel := MeshInstance3D.new()
		var wheel_mesh := CylinderMesh.new()
		wheel_mesh.top_radius = 0.43
		wheel_mesh.bottom_radius = 0.43
		wheel_mesh.height = 0.22
		wheel.mesh = wheel_mesh
		wheel.rotation_degrees.z = 90.0
		wheel.position = Vector3(0, 0.46, z)
		wheel.material_override = dark
		bike.add_child(wheel)
	var chassis := MeshInstance3D.new()
	var chassis_mesh := BoxMesh.new()
	chassis_mesh.size = Vector3(0.42, 0.42, 1.35)
	chassis.mesh = chassis_mesh
	chassis.position = Vector3(0, 0.78, 0.0)
	chassis.material_override = frame
	bike.add_child(chassis)
	var tank := MeshInstance3D.new()
	var tank_mesh := SphereMesh.new()
	tank_mesh.radius = 0.52
	tank_mesh.height = 0.72
	tank.mesh = tank_mesh
	tank.scale = Vector3(0.72, 0.72, 1.0)
	tank.position = Vector3(0, 1.02, -0.18)
	tank.material_override = accent
	bike.add_child(tank)
	var seat := MeshInstance3D.new()
	var seat_mesh := BoxMesh.new()
	seat_mesh.size = Vector3(0.5, 0.16, 0.72)
	seat.mesh = seat_mesh
	seat.position = Vector3(0, 1.13, 0.55)
	seat.material_override = dark
	bike.add_child(seat)
	var front_fork := MeshInstance3D.new()
	var fork_mesh := CylinderMesh.new()
	fork_mesh.top_radius = 0.055
	fork_mesh.bottom_radius = 0.055
	fork_mesh.height = 1.0
	front_fork.mesh = fork_mesh
	front_fork.position = Vector3(0, 0.92, -0.78)
	front_fork.rotation.x = deg_to_rad(-12.0)
	front_fork.material_override = frame
	bike.add_child(front_fork)
	var rear_fender := MeshInstance3D.new()
	var fender_mesh := BoxMesh.new()
	fender_mesh.size = Vector3(0.65, 0.14, 0.6)
	rear_fender.mesh = fender_mesh
	rear_fender.position = Vector3(0, 0.95, 0.82)
	rear_fender.material_override = accent
	bike.add_child(rear_fender)
	var handlebar := MeshInstance3D.new()
	var handle_mesh := BoxMesh.new()
	handle_mesh.size = Vector3(1.05, 0.08, 0.12)
	handlebar.mesh = handle_mesh
	handlebar.position = Vector3(0, 1.42, -0.73)
	handlebar.material_override = dark
	bike.add_child(handlebar)
	var headlight := MeshInstance3D.new()
	var lamp_mesh := SphereMesh.new()
	lamp_mesh.radius = 0.18
	headlight.mesh = lamp_mesh
	headlight.scale = Vector3(0.8, 0.55, 0.45)
	headlight.position = Vector3(0, 1.18, -0.92)
	headlight.material_override = _material(Color("#fff1bd"))
	bike.add_child(headlight)
	if with_rider:
		var rider_body := MeshInstance3D.new()
		var torso_mesh := CapsuleMesh.new()
		torso_mesh.radius = 0.27
		torso_mesh.height = 0.92
		rider_body.mesh = torso_mesh
		rider_body.position = Vector3(0, 1.82, 0.08)
		rider_body.rotation.x = deg_to_rad(-28.0)
		rider_body.material_override = _material(Color("#1c5ca5"))
		bike.add_child(rider_body)
		var helmet := MeshInstance3D.new()
		var helmet_mesh := SphereMesh.new()
		helmet_mesh.radius = 0.3
		helmet.mesh = helmet_mesh
		helmet.position = Vector3(0, 2.28, -0.3)
		helmet.material_override = accent
		bike.add_child(helmet)
		var visor := MeshInstance3D.new()
		var visor_mesh := BoxMesh.new()
		visor_mesh.size = Vector3(0.42, 0.12, 0.08)
		visor.mesh = visor_mesh
		visor.position = Vector3(0, 2.29, -0.55)
		visor.material_override = _material(Color("#17212d"))
		bike.add_child(visor)
		for side in [-1.0, 1.0]:
			var arm := MeshInstance3D.new()
			var arm_mesh := CylinderMesh.new()
			arm_mesh.top_radius = 0.09
			arm_mesh.bottom_radius = 0.12
			arm_mesh.height = 0.78
			arm.mesh = arm_mesh
			arm.position = Vector3(float(side) * 0.28, 1.7, -0.43)
			arm.rotation.x = deg_to_rad(-42.0)
			arm.rotation.z = deg_to_rad(float(side) * -24.0)
			arm.material_override = rider_body.material_override
			bike.add_child(arm)
			var leg := MeshInstance3D.new()
			var leg_mesh := CylinderMesh.new()
			leg_mesh.top_radius = 0.12
			leg_mesh.bottom_radius = 0.1
			leg_mesh.height = 0.78
			leg.mesh = leg_mesh
			leg.position = Vector3(float(side) * 0.22, 1.05, 0.42)
			leg.rotation.x = deg_to_rad(52.0)
			leg.rotation.z = deg_to_rad(float(side) * 22.0)
			leg.material_override = _material(Color("#202a38"))
			bike.add_child(leg)
	return bike

func _add_ai_racers() -> void:
	var colors: Array[Color] = [Color("#28a6d8"), Color("#f0b43c"), Color("#8d63d6"), Color("#40a878")]
	for index in range(4):
		var racer := Node3D.new()
		racer.name = "AIRacer%d" % index
		racer.position = Vector3([-3.2, 2.8, -1.8, 1.6][index], 0.0, -65.0 - float(index) * 78.0)
		racer.set_meta("speed", 17.0 + float(index) * 2.4)
		racer.set_meta("start_z", racer.position.z)
		racer.set_meta("lane", racer.position.x)
		racer.add_to_group("ai_racers")
		add_child(racer)
		_add_motorcycle_visual(racer, colors[index], true)

func _update_ai_racers(delta: float) -> void:
	for racer in get_tree().get_nodes_in_group("ai_racers"):
		if not is_instance_valid(racer) or car == null:
			continue
		racer.position.z -= float(racer.get_meta("speed", 20.0)) * delta
		if racer.position.z > car.position.z + 28.0:
			racer.position.z = car.position.z - 260.0 - randf() * 100.0
			racer.position.x = float(racer.get_meta("lane", 0.0))

func _add_car_visual(parent: Node3D) -> void:
	var paint := _get_equipped_car_paint()
	var body := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = Vector3(1.6, 0.55, 2.8)
	body.mesh = mesh
	body.position.y = 0.35
	body.material_override = _material(paint)
	parent.add_child(body)
	var cabin := MeshInstance3D.new()
	var cabin_mesh := BoxMesh.new()
	cabin_mesh.size = Vector3(1.2, 0.55, 1.25)
	cabin.mesh = cabin_mesh
	cabin.position = Vector3(0, 0.88, -0.18)
	cabin.material_override = _material(Color("#b9dce9"))
	parent.add_child(cabin)
	for x in [-0.83, 0.83]:
		for z in [-0.92, 0.92]:
			var wheel := MeshInstance3D.new()
			var wheel_mesh := CylinderMesh.new()
			wheel_mesh.top_radius = 0.34
			wheel_mesh.bottom_radius = 0.34
			wheel_mesh.height = 0.22
			wheel.mesh = wheel_mesh
			wheel.rotation_degrees.z = 90
			wheel.position = Vector3(x, 0.0, z)
			wheel.material_override = _material(Color("#202329"))
			parent.add_child(wheel)

func _add_scenery_hill(position: Vector3, scale: Vector3, color: Color) -> void:
	var hill := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = 1.0
	mesh.height = 2.0
	hill.mesh = mesh
	hill.position = position
	hill.scale = scale
	hill.material_override = _material(color)
	add_child(hill)

func _add_road_hazard(data: Dictionary) -> void:
	var width := float(data.get("width", 1.8))
	var height := float(data.get("height", 1.0))
	var depth := float(data.get("depth", 1.4))
	var position := Vector3(float(data.get("x", 0.0)), height * 0.5, float(data.get("z", -120.0)))
	var visual := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = Vector3(width, height, depth)
	visual.mesh = mesh
	visual.position = position
	visual.material_override = _material(Color("#f28c28"))
	add_child(visual)
	var body := StaticBody3D.new()
	body.position = position
	body.add_to_group("hazards")
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(width, height, depth)
	collision.shape = shape
	body.add_child(collision)
	add_child(body)

func _add_road_checkpoint(data: Dictionary) -> void:
	var checkpoint := Node3D.new()
	var x := float(data.get("x", 0.0))
	var z := float(data.get("z", -240.0))
	checkpoint.position = Vector3(x, 0.0, z)
	add_child(checkpoint)
	var pole := MeshInstance3D.new()
	var pole_mesh := BoxMesh.new()
	pole_mesh.size = Vector3(0.16, 3.4, 0.16)
	pole.mesh = pole_mesh
	pole.position = Vector3(0.0, 1.7, 0.0)
	pole.material_override = _material(Color("#e6edf5"))
	checkpoint.add_child(pole)
	var flag := MeshInstance3D.new()
	var flag_mesh := BoxMesh.new()
	flag_mesh.size = Vector3(1.3, 0.7, 0.12)
	flag.mesh = flag_mesh
	flag.position = Vector3(0.62, 3.0, 0.0)
	flag.material_override = _material(Color("#ffbd4a"))
	checkpoint.add_child(flag)
	checkpoint.set_meta("checkpoint_z", z)
	checkpoint.set_meta("checkpoint_x", x)
	checkpoint.add_to_group("route_checkpoints")

func _activate_route_checkpoint(checkpoint: Node3D) -> void:
	mission_progress += 1
	mission_complete = mission_target > 0 and mission_progress >= mission_target
	checkpoint_z = float(checkpoint.get_meta("checkpoint_z", checkpoint_z))
	checkpoint_x = float(checkpoint.get_meta("checkpoint_x", 0.0))
	route_status_label.text = "CHECKPOINT %d/%d  •  BENTURAN: %d" % [mission_progress, mission_target, crashes_remaining] if mission_target > 0 else "CHECKPOINT AKTIF  •  BENTURAN: %d" % crashes_remaining
	route_status_label.add_theme_color_override("font_color", Color("#7df0bd"))
	checkpoint.queue_free()

func _handle_hazard_collision() -> void:
	crashes_remaining -= 1
	if crashes_remaining <= 0:
		_finish_level(false)
		return
	car.global_position = Vector3(checkpoint_x, 0.8, checkpoint_z + 8.0)
	car.rotation = Vector3.ZERO
	car.velocity = Vector3.ZERO
	speed = 0.0
	route_status_label.text = "TERTABRAK!  •  SISA: %d" % crashes_remaining
	route_status_label.add_theme_color_override("font_color", Color("#ffcc75"))

func _add_box(position: Vector3, size: Vector3, color: Color, solid: bool) -> void:
	var visual := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	visual.mesh = mesh
	visual.position = position
	visual.material_override = _material(color)
	add_child(visual)
	if solid:
		var body := StaticBody3D.new()
		body.position = position
		var collision := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size
		collision.shape = shape
		body.add_child(collision)
		add_child(body)

func _material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.9
	return material

func _build_hud() -> void:
	if is_instance_valid(startup_overlay):
		startup_overlay.queue_free()
		startup_overlay = null
	var layer := CanvasLayer.new()
	add_child(layer)
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.add_child(root)

	var title := Label.new()
	title.text = "%s  •  %s  •  LEVEL %d/%d" % [game_title, current_level_title, GameManager.current_level_index + 1, maxi(campaign_levels.size(), 1)]
	title.position = Vector2(28, 20)
	title.add_theme_font_size_override("font_size", 25)
	title.add_theme_color_override("font_color", Color.WHITE)
	root.add_child(title)
	speed_label = Label.new()
	speed_label.position = Vector2(30, 58)
	speed_label.add_theme_font_size_override("font_size", 22)
	speed_label.add_theme_color_override("font_color", Color.WHITE)
	root.add_child(speed_label)
	route_status_label = Label.new()
	route_status_label.position = Vector2(30, 88)
	route_status_label.text = ("MISI: %s 0/%d  •  BENTURAN: %d" % [mission_title, mission_target, crashes_remaining]) if mission_target > 0 else "BENTURAN TERSISA: %d" % crashes_remaining
	route_status_label.add_theme_font_size_override("font_size", 17)
	route_status_label.add_theme_color_override("font_color", Color("#ffe0a3"))
	root.add_child(route_status_label)
	if motorcycle_mode:
		race_position_label = Label.new()
		race_position_label.position = Vector2(30, 116)
		race_position_label.text = "POSISI 5/5  •  WAKTU 00:00"
		race_position_label.add_theme_font_size_override("font_size", 20)
		race_position_label.add_theme_color_override("font_color", Color("#ffffff"))
		root.add_child(race_position_label)

	startup_status_label = Label.new()
	startup_status_label.position = Vector2(30, 142)
	startup_status_label.text = "MEMUAT RUNTIME 3D..."
	startup_status_label.add_theme_font_size_override("font_size", 16)
	startup_status_label.add_theme_color_override("font_color", Color("#b9e8ff"))
	root.add_child(startup_status_label)

	var viewport_size := get_viewport().get_visible_rect().size
	var control_size := clampf(viewport_size.y * 0.15, 76.0, 112.0)

	var back := Button.new()
	back.text = "KEMBALI"
	_style_control_button(back, false, true)
	back.anchor_left = 1.0
	back.anchor_right = 1.0
	back.offset_left = -174.0
	back.offset_top = 18.0
	back.offset_right = -18.0
	back.offset_bottom = 66.0
	back.pressed.connect(_exit_game)
	root.add_child(back)

	var left_button := _make_hold_button(root, "◀", Vector2.ZERO, Vector2(control_size, control_size), "left")
	_place_bottom_control(left_button, 24.0, control_size, false)
	var right_button := _make_hold_button(root, "▶", Vector2.ZERO, Vector2(control_size, control_size), "right")
	_place_bottom_control(right_button, 24.0 + control_size + 12.0, control_size, false)
	var brake_button := _make_hold_button(root, "REM", Vector2.ZERO, Vector2(control_size, control_size), "brake")
	_place_bottom_control(brake_button, 24.0, control_size, true)
	var gas_button := _make_hold_button(root, "GAS", Vector2.ZERO, Vector2(control_size * 1.25, control_size), "gas")
	_place_bottom_control(gas_button, 24.0 + control_size + 12.0, control_size, true)

	quality_button = Button.new()
	_style_control_button(quality_button, false, true)
	quality_button.position = Vector2(28, 112)
	quality_button.custom_minimum_size = Vector2(160, 42)
	quality_button.pressed.connect(_cycle_quality)
	root.add_child(quality_button)
	_update_quality_label()

func _place_bottom_control(button: Control, margin: float, size: float, from_right: bool) -> void:
	button.anchor_top = 1.0
	button.anchor_bottom = 1.0
	if from_right:
		button.anchor_left = 1.0
		button.anchor_right = 1.0
		button.offset_left = -margin - size
		button.offset_right = -margin
	else:
		button.anchor_left = 0.0
		button.anchor_right = 0.0
		button.offset_left = margin
		button.offset_right = margin + size
	button.offset_top = -size - 24.0
	button.offset_bottom = -24.0
	button.custom_minimum_size = Vector2(size, size)

func _make_hold_button(root: Control, caption: String, at: Vector2, size: Vector2, action: String) -> Button:
	var button := Button.new()
	button.text = caption
	_style_control_button(button, action == "gas", action == "gas" or action == "brake")
	button.add_theme_font_size_override("font_size", 24 if action == "left" or action == "right" else 19)
	button.focus_mode = Control.FOCUS_NONE
	button.position = at
	button.custom_minimum_size = size
	button.button_down.connect(func(): _set_control(action, true))
	button.button_up.connect(func(): _set_control(action, false))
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

func _set_control(action: String, pressed: bool) -> void:
	match action:
		"left": steer_left = pressed
		"right": steer_right = pressed
		"gas": throttle = pressed
		"brake": braking = pressed

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			var screen := get_viewport().get_visible_rect().size
			var point: Vector2 = event.position
			var action := ""
			if point.y >= screen.y * 0.64:
				if point.x <= screen.x * 0.11:
					action = "left"
				elif point.x <= screen.x * 0.23:
					action = "right"
				elif point.x >= screen.x * 0.88:
					action = "brake"
				elif point.x >= screen.x * 0.76:
					action = "gas"
			if not action.is_empty():
				active_touches[event.index] = action
		else:
			active_touches.erase(event.index)
		_refresh_touch_controls()

func _refresh_touch_controls() -> void:
	steer_left = false
	steer_right = false
	throttle = false
	braking = false
	for action in active_touches.values():
		match action:
			"left": steer_left = true
			"right": steer_right = true
			"gas": throttle = true
			"brake": braking = true

func _physics_process(delta: float) -> void:
	if car == null or finished:
		return
	if motorcycle_mode and (throttle or braking or steer_left or steer_right or absf(speed) > 0.5):
		race_elapsed += delta
	var accelerating := throttle or Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP)
	var slowing := braking or Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN)
	var steer := float(steer_right or Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT)) - float(steer_left or Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT))
	if accelerating:
		speed = move_toward(speed, max_speed, 15.0 * delta)
	elif slowing:
		speed = move_toward(speed, 0.0, 28.0 * delta)
	else:
		speed = move_toward(speed, 0.0, 5.0 * delta)
	if absf(speed) > 0.5:
		car.rotation.y += steer * 1.15 * signf(speed) * delta
	car.velocity.x = -sin(car.rotation.y) * speed
	car.velocity.z = -cos(car.rotation.y) * speed
	car.velocity.y = -9.8
	car.move_and_slide()
	for collision_index in range(car.get_slide_collision_count()):
		var hit := car.get_slide_collision(collision_index).get_collider() as Node
		if hit != null and hit.is_in_group("hazards"):
			_handle_hazard_collision()
			return
	for checkpoint in get_tree().get_nodes_in_group("route_checkpoints"):
		if is_instance_valid(checkpoint) and car.global_position.z <= float(checkpoint.get_meta("checkpoint_z", 0.0)):
			_activate_route_checkpoint(checkpoint as Node3D)
	if car.global_position.x > 5.4:
		car.global_position.x = 5.4
	elif car.global_position.x < -5.4:
		car.global_position.x = -5.4
	if car.global_position.z < -road_length + 8.0:
		speed = 0.0
		_finish_level()
	if motorcycle_mode and motorcycle_visual != null:
		motorcycle_visual.rotation.z = lerpf(motorcycle_visual.rotation.z, -steer * clampf(absf(speed) / 38.0, 0.0, 1.0) * 0.34, delta * 5.0)
	var camera_offset := Vector3(0, 4.4, 8.6) if motorcycle_mode else Vector3(0, 5.2, 10.5)
	var camera_target := car.global_position + car.global_transform.basis.z * camera_offset.z + Vector3(0, camera_offset.y, 0)
	camera.global_position = camera.global_position.lerp(camera_target, minf(1.0, delta * 4.0))
	camera.look_at(car.global_position + (Vector3(0, 1.0, -4.0) if motorcycle_mode else Vector3(0, 1.0, -4.0)), Vector3.UP)
	speed_label.text = "KECEPATAN  %d km/j" % int(absf(speed) * 3.6)
	if motorcycle_mode:
		_update_race_hud()

func _finish_level(success: bool = true) -> void:
	if finished:
		return
	finished = true
	var has_next := success and GameManager.current_level_index + 1 < campaign_levels.size()
	if success and mission_complete and mission_reward > 0:
		mission_reward_earned = GameManager.claim_level_reward(GameManager.current_game_id, GameManager.current_level_index, mission_reward)
	if success:
		GameManager.save_campaign_progress(GameManager.current_game_id, GameManager.current_level_index + (1 if has_next else 0), not has_next)
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := ColorRect.new()
	panel.color = Color(0.03, 0.06, 0.11, 0.94)
	panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.add_child(panel)
	var content := VBoxContainer.new()
	content.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	content.position = Vector2(-220, -100)
	content.custom_minimum_size = Vector2(440, 200)
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.add_theme_constant_override("separation", 14)
	panel.add_child(content)
	var label := Label.new()
	var mission_result := ""
	if mission_target > 0:
		if mission_complete:
			mission_result = "\nMISI SELESAI! +%d KOIN" % mission_reward_earned if mission_reward_earned > 0 else "\nMISI SELESAI! HADIAH SUDAH DIAMBIL"
		else:
			mission_result = "\nMisi belum selesai: %d/%d checkpoint" % [mission_progress, mission_target]
	label.text = (("LEVEL %d SELESAI!\nRute berikutnya lebih menantang." % (GameManager.current_level_index + 1)) if has_next else "KAMPANYE CITY DRIVER SELESAI!\nSemua rute berhasil ditaklukkan.") + mission_result
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 27)
	label.add_theme_color_override("font_color", Color.WHITE)
	content.add_child(label)
	if not success:
		var retry := Button.new()
		retry.text = "ULANGI RUTE"
		retry.custom_minimum_size = Vector2(300, 54)
		retry.pressed.connect(func(): get_tree().reload_current_scene())
		content.add_child(retry)
	elif has_next:
		var next_button := Button.new()
		next_button.text = "RUTE BERIKUTNYA  ▶"
		next_button.custom_minimum_size = Vector2(300, 54)
		next_button.pressed.connect(_advance_level)
		content.add_child(next_button)
	var back := Button.new()
	back.text = "KEMBALI KE LIBRARY"
	back.custom_minimum_size = Vector2(300, 48)
	back.pressed.connect(_exit_game)
	content.add_child(back)

func _advance_level() -> void:
	GameManager.current_level_index += 1
	get_tree().reload_current_scene()

func _cycle_quality() -> void:
	quality_level = (quality_level + 1) % 3
	_update_quality_label()
	var sun := get_node_or_null("DirectionalLight3D") as DirectionalLight3D
	if sun != null:
		sun.shadow_enabled = quality_level > 0
	world_environment.ambient_light_energy = [0.55, 0.68, 0.78][quality_level]
	world_environment.fog_enabled = quality_level == 2
	world_environment.fog_light_color = Color("#a9cbe0")
	world_environment.fog_density = 0.0015 if quality_level == 2 else 0.0

func _update_quality_label() -> void:
	if quality_button != null:
		quality_button.text = "GRAFIS: " + ["LOW", "MEDIUM", "HIGH"][quality_level]

func _process(delta: float) -> void:
	if car != null and speed_label != null:
		speed_label.text = "KECEPATAN  %d km/j" % int(absf(speed) * 3.6)
	if motorcycle_mode and not finished:
		_update_ai_racers(delta)
	_animate_3d_characters(delta)


func _animate_3d_characters(delta: float) -> void:
	for character in get_tree().get_nodes_in_group("animated_humanoids"):
		if not is_instance_valid(character):
			continue
		var phase := float(character.get_meta("animation_phase", 0.0)) + delta * float(character.get_meta("walk_speed", 3.8))
		character.set_meta("animation_phase", phase)
		var left_leg := character.get_node_or_null("LegLeft") as Node3D
		var right_leg := character.get_node_or_null("LegRight") as Node3D
		var left_arm := character.get_node_or_null("ArmLeft") as Node3D
		var right_arm := character.get_node_or_null("ArmRight") as Node3D
		var gait := sin(phase) * 0.48
		var stumble := float(character.get_meta("stumble_time", 0.0))
		if car != null and stumble <= 0.0:
			var distance := Vector2(character.global_position.x - car.global_position.x, character.global_position.z - car.global_position.z).length()
			if distance < 3.25 and absf(speed) > 8.0:
				stumble = 1.35
				character.set_meta("stumble_time", stumble)
		if stumble > 0.0:
			stumble = maxf(0.0, stumble - delta)
			character.set_meta("stumble_time", stumble)
			var fall_amount := minf(1.0, stumble / 0.28) if stumble > 1.0 else maxf(0.0, 1.0 - stumble / 1.0)
			character.rotation.z = lerpf(0.0, 1.05, fall_amount)
			character.position.y = lerpf(0.0, -0.42, fall_amount)
			if left_arm: left_arm.rotation.z = lerpf(0.0, -1.3, fall_amount)
			if right_arm: right_arm.rotation.z = lerpf(0.0, 1.3, fall_amount)
			if left_leg: left_leg.rotation.x = lerpf(gait, -0.35, fall_amount)
			if right_leg: right_leg.rotation.x = lerpf(-gait, 0.35, fall_amount)
		else:
			character.rotation.z = 0.0
			character.position.y = sin(phase * 2.0) * 0.035
			if left_leg: left_leg.rotation.x = gait
			if right_leg: right_leg.rotation.x = -gait
			if left_arm: left_arm.rotation.x = -gait * 0.72
			if right_arm: right_arm.rotation.x = gait * 0.72

func _exit_game() -> void:
	get_tree().change_scene_to_file("res://scenes/library/library.tscn")

func _show_error(message: String) -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var label := Label.new()
	label.text = message
	label.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	label.add_theme_font_size_override("font_size", 28)
	layer.add_child(label)
	var button := Button.new()
	button.text = "KEMBALI"
	button.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	button.position = Vector2(-70, -70)
	button.pressed.connect(_exit_game)
	layer.add_child(button)
