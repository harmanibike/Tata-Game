class_name TataAssetLibrary
extends RefCounted
## Shared built-in character primitives. Game packs can reference these templates
## while keeping unique meshes/textures inside their own .tata-game package.

static func create_humanoid_2d(parent: Node, skin: Color = Color("#d9a078"), outfit: Color = Color("#3976b8")) -> Node2D:
	var root := Node2D.new()
	root.name = "HumanoidCharacter"
	parent.add_child(root)
	# Torso and head
	_add_polygon(root, [Vector2(-11, -8), Vector2(11, -8), Vector2(13, 13), Vector2(-13, 13)], outfit)
	_add_ellipse(root, Vector2(0, -20), Vector2(9, 10), skin)
	_add_ellipse(root, Vector2(-3, -21), Vector2(1.5, 2), Color("#202633"))
	_add_ellipse(root, Vector2(3, -21), Vector2(1.5, 2), Color("#202633"))
	_add_ellipse(root, Vector2(0, -29), Vector2(10, 4), Color("#49352f"))
	# Pivot limbs are animated by the runtime: run, jump, fall and shoot.
	var left_arm := Node2D.new()
	left_arm.name = "LeftArm"
	left_arm.position = Vector2(-10, -5)
	root.add_child(left_arm)
	_add_line(left_arm, [Vector2.ZERO, Vector2(-7, 10), Vector2(-6, 19)], skin, 5.5)
	_add_ellipse(left_arm, Vector2(-6, 20), Vector2(3.5, 3.5), skin)
	var right_arm := Node2D.new()
	right_arm.name = "RightArm"
	right_arm.position = Vector2(10, -5)
	root.add_child(right_arm)
	_add_line(right_arm, [Vector2.ZERO, Vector2(7, 10), Vector2(6, 19)], skin, 5.5)
	_add_ellipse(right_arm, Vector2(6, 20), Vector2(3.5, 3.5), skin)
	var left_leg := Node2D.new()
	left_leg.name = "LeftLeg"
	left_leg.position = Vector2(-6, 12)
	root.add_child(left_leg)
	_add_line(left_leg, [Vector2.ZERO, Vector2(-2, 12), Vector2(-3, 22)], Color("#27364f"), 6.5)
	_add_line(left_leg, [Vector2(-3, 22), Vector2(-8, 24)], Color("#202633"), 5.5)
	var right_leg := Node2D.new()
	right_leg.name = "RightLeg"
	right_leg.position = Vector2(6, 12)
	root.add_child(right_leg)
	_add_line(right_leg, [Vector2.ZERO, Vector2(2, 12), Vector2(3, 22)], Color("#27364f"), 6.5)
	_add_line(right_leg, [Vector2(3, 22), Vector2(8, 24)], Color("#202633"), 5.5)
	return root

static func create_monster_2d(parent: Node, body_color: Color = Color("#8c5bc4")) -> Node2D:
	var root := Node2D.new()
	root.name = "MonsterCharacter"
	parent.add_child(root)
	_add_polygon(root, [Vector2(-16, -8), Vector2(-12, -19), Vector2(0, -23), Vector2(12, -19), Vector2(17, -7), Vector2(14, 12), Vector2(-14, 12)], body_color)
	_add_polygon(root, [Vector2(-11, -18), Vector2(-18, -31), Vector2(-5, -25)], Color("#e8c78b"))
	_add_polygon(root, [Vector2(11, -18), Vector2(18, -31), Vector2(5, -25)], Color("#e8c78b"))
	_add_ellipse(root, Vector2(-6, -10), Vector2(3, 4), Color("#fff1d6"))
	_add_ellipse(root, Vector2(6, -10), Vector2(3, 4), Color("#fff1d6"))
	_add_ellipse(root, Vector2(-6, -10), Vector2(1.4, 2.5), Color("#b52f42"))
	_add_ellipse(root, Vector2(6, -10), Vector2(1.4, 2.5), Color("#b52f42"))
	_add_polygon(root, [Vector2(-7, 0), Vector2(7, 0), Vector2(4, 6), Vector2(-4, 6)], Color("#f3e7d0"))
	_add_line(root, [Vector2(-13, -3), Vector2(-22, 5), Vector2(-20, 13)], body_color.darkened(0.12), 6)
	_add_line(root, [Vector2(13, -3), Vector2(22, 5), Vector2(20, 13)], body_color.darkened(0.12), 6)
	_add_line(root, [Vector2(-7, 10), Vector2(-9, 21), Vector2(-10, 26)], body_color.darkened(0.18), 7)
	_add_line(root, [Vector2(7, 10), Vector2(9, 21), Vector2(10, 26)], body_color.darkened(0.18), 7)
	_add_polygon(root, [Vector2(14, 3), Vector2(25, 9), Vector2(30, 5), Vector2(26, 15), Vector2(17, 13)], body_color)
	return root

static func create_humanoid_3d(parent: Node3D, skin: Color = Color("#d9a078"), outfit: Color = Color("#3976b8"), style: String = "default") -> Node3D:
	var root := Node3D.new()
	root.name = "HumanoidCharacter"
	root.add_to_group("animated_humanoids")
	root.set_meta("animation_phase", randf() * TAU)
	root.set_meta("animation_mode", "run" if randf() < 0.25 else "walk")
	root.set_meta("walk_speed", randf_range(6.2, 7.4) if root.get_meta("animation_mode") == "run" else randf_range(3.0, 4.6))
	parent.add_child(root)
	# Torso and head
	_add_capsule(root, Vector3(0, 1.18, 0), 0.28, 0.72, outfit)
	_add_sphere(root, Vector3(0, 1.82, 0), Vector3(0.23, 0.27, 0.22), skin)
	_add_sphere(root, Vector3(0, 2.02, -0.015), Vector3(0.24, 0.12, 0.23), Color("#49352f"))
	_add_sphere(root, Vector3(-0.085, 1.84, -0.19), Vector3(0.035, 0.045, 0.025), Color("#202633"))
	_add_sphere(root, Vector3(0.085, 1.84, -0.19), Vector3(0.035, 0.045, 0.025), Color("#202633"))
	# Pivoted limbs allow natural walking, running, jumping and fall reactions.
	var left_arm := Node3D.new()
	left_arm.name = "ArmLeft"
	left_arm.position = Vector3(-0.39, 1.48, 0)
	root.add_child(left_arm)
	_add_capsule(left_arm, Vector3(0, -0.27, 0), 0.095, 0.62, outfit, Vector3(0, 0, -8))
	_add_sphere(left_arm, Vector3(0, -0.58, -0.01), Vector3(0.11, 0.12, 0.11), skin)
	var right_arm := Node3D.new()
	right_arm.name = "ArmRight"
	right_arm.position = Vector3(0.39, 1.48, 0)
	root.add_child(right_arm)
	_add_capsule(right_arm, Vector3(0, -0.27, 0), 0.095, 0.62, outfit, Vector3(0, 0, 8))
	_add_sphere(right_arm, Vector3(0, -0.58, -0.01), Vector3(0.11, 0.12, 0.11), skin)
	var left_leg := Node3D.new()
	left_leg.name = "LegLeft"
	left_leg.position = Vector3(-0.15, 0.82, 0)
	root.add_child(left_leg)
	_add_capsule(left_leg, Vector3(0, -0.25, 0), 0.12, 0.66, Color("#26364f"))
	_add_box_mesh(left_leg, Vector3(0, -0.62, -0.08), Vector3(0.22, 0.13, 0.38), Color("#202633"))
	var right_leg := Node3D.new()
	right_leg.name = "LegRight"
	right_leg.position = Vector3(0.15, 0.82, 0)
	root.add_child(right_leg)
	_add_capsule(right_leg, Vector3(0, -0.25, 0), 0.12, 0.66, Color("#26364f"))
	_add_box_mesh(right_leg, Vector3(0, -0.62, -0.08), Vector3(0.22, 0.13, 0.38), Color("#202633"))
	# Distinct silhouette accessories for selectable 3D character outfits.
	match style:
		"ocean":
			_add_box_mesh(root, Vector3(0, 1.2, 0.31), Vector3(0.42, 0.48, 0.2), Color("#174b79"))
			_add_box_mesh(root, Vector3(0, 1.61, 0.02), Vector3(0.52, 0.12, 0.48), Color("#e9f5ff"))
		"forest":
			_add_sphere(root, Vector3(0, 2.12, 0), Vector3(0.31, 0.11, 0.29), Color("#285c3c"))
			_add_box_mesh(root, Vector3(0, 1.17, 0.19), Vector3(0.48, 0.42, 0.18), Color("#6d5434"))
		"royal":
			_add_box_mesh(root, Vector3(0, 2.12, 0), Vector3(0.34, 0.13, 0.28), Color("#e2b94f"))
			_add_sphere(root, Vector3(0, 2.23, -0.01), Vector3(0.07, 0.12, 0.07), Color("#b84f69"))
			_add_box_mesh(root, Vector3(-0.43, 1.48, 0), Vector3(0.16, 0.36, 0.24), Color("#d9b65d"))
			_add_box_mesh(root, Vector3(0.43, 1.48, 0), Vector3(0.16, 0.36, 0.24), Color("#d9b65d"))
		"sunset":
			_add_box_mesh(root, Vector3(0, 2.08, 0), Vector3(0.42, 0.09, 0.28), Color("#f0a04b"))
			_add_box_mesh(root, Vector3(0, 1.95, -0.23), Vector3(0.42, 0.07, 0.08), Color("#8e3f37"))
	return root

static func create_animal_3d(parent: Node3D, fur: Color = Color("#b77a45")) -> Node3D:
	var root := Node3D.new()
	root.name = "AnimalCharacter"
	parent.add_child(root)
	_add_sphere(root, Vector3(0, 0.72, 0), Vector3(0.58, 0.38, 0.9), fur)
	_add_sphere(root, Vector3(0, 1.02, -0.68), Vector3(0.34, 0.34, 0.34), fur)
	for side in [-1.0, 1.0]:
		_add_sphere(root, Vector3(side * 0.23, 1.35, -0.72), Vector3(0.12, 0.24, 0.11), fur)
		_add_capsule(root, Vector3(side * 0.34, 0.28, -0.48), 0.10, 0.55, fur)
		_add_capsule(root, Vector3(side * 0.34, 0.28, 0.48), 0.10, 0.55, fur)
	_add_sphere(root, Vector3(0, 0.82, 0.94), Vector3(0.09, 0.09, 0.48), fur)
	_add_sphere(root, Vector3(-0.12, 1.08, -0.97), Vector3(0.04, 0.05, 0.035), Color("#202633"))
	_add_sphere(root, Vector3(0.12, 1.08, -0.97), Vector3(0.04, 0.05, 0.035), Color("#202633"))
	return root

static func create_monster_3d(parent: Node3D, hide_color: Color = Color("#7850a8")) -> Node3D:
	var root := Node3D.new()
	root.name = "MonsterCharacter"
	parent.add_child(root)
	_add_sphere(root, Vector3(0, 1.0, 0), Vector3(0.58, 0.72, 0.42), hide_color)
	_add_sphere(root, Vector3(0, 1.92, -0.02), Vector3(0.38, 0.4, 0.34), hide_color)
	for side in [-1.0, 1.0]:
		_add_capsule(root, Vector3(side * 0.72, 1.1, 0), 0.15, 0.9, hide_color.darkened(0.12), Vector3(0, 0, side * -18))
		_add_sphere(root, Vector3(side * 0.88, 0.65, -0.02), Vector3(0.18, 0.17, 0.18), hide_color)
		_add_sphere(root, Vector3(side * 0.19, 2.27, 0.0), Vector3(0.09, 0.3, 0.09), Color("#e6d3a2"))
		_add_sphere(root, Vector3(side * 0.14, 1.98, -0.31), Vector3(0.055, 0.07, 0.035), Color("#ffcf55"))
	_add_capsule(root, Vector3(-0.22, 0.38, 0), 0.16, 0.72, hide_color.darkened(0.2))
	_add_capsule(root, Vector3(0.22, 0.38, 0), 0.16, 0.72, hide_color.darkened(0.2))
	_add_sphere(root, Vector3(0, 1.75, -0.34), Vector3(0.13, 0.08, 0.04), Color("#f2e6d5"))
	return root

static func _add_ellipse(parent: Node2D, center: Vector2, radius: Vector2, color: Color) -> void:
	var shape := Polygon2D.new()
	var points := PackedVector2Array()
	for index in range(16):
		var angle := TAU * float(index) / 16.0
		points.append(Vector2(cos(angle) * radius.x, sin(angle) * radius.y))
	shape.polygon = points
	shape.position = center
	shape.color = color
	parent.add_child(shape)

static func _add_polygon(parent: Node2D, points: Array[Vector2], color: Color) -> void:
	var shape := Polygon2D.new()
	shape.polygon = PackedVector2Array(points)
	shape.color = color
	parent.add_child(shape)

static func _add_line(parent: Node2D, points: Array[Vector2], color: Color, width: float) -> void:
	var line := Line2D.new()
	line.points = PackedVector2Array(points)
	line.width = width
	line.default_color = color
	line.joint_mode = Line2D.LINE_JOINT_ROUND
	parent.add_child(line)

static func _add_sphere(parent: Node3D, at: Vector3, scale: Vector3, color: Color) -> void:
	var node := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = 0.5
	mesh.height = 1.0
	node.mesh = mesh
	node.position = at
	node.scale = scale * 2.0
	node.material_override = _material(color)
	parent.add_child(node)

static func _add_capsule(parent: Node3D, at: Vector3, radius: float, height: float, color: Color, rotation: Vector3 = Vector3.ZERO) -> void:
	var node := MeshInstance3D.new()
	var mesh := CapsuleMesh.new()
	mesh.radius = radius
	mesh.height = height
	node.mesh = mesh
	node.position = at
	node.rotation_degrees = rotation
	node.material_override = _material(color)
	parent.add_child(node)

static func _add_box_mesh(parent: Node3D, at: Vector3, size: Vector3, color: Color) -> void:
	var node := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	node.mesh = mesh
	node.position = at
	node.material_override = _material(color)
	parent.add_child(node)

static func _material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.78
	return material
