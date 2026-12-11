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
