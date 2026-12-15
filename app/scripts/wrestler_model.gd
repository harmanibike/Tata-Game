extends Node3D
class_name TataWrestlerModel

## Loads a real, rigged wrestler scene (normally imported from .glb).
## This intentionally does not generate capsule/sphere body parts.

@export var wrestler_scene: PackedScene
@export var animation_player_path: NodePath

var model_instance: Node3D
var skeleton: Skeleton3D
var animation_player: AnimationPlayer

func _ready() -> void:
	if wrestler_scene != null:
		load_wrestler(wrestler_scene)

func load_wrestler(scene: PackedScene) -> bool:
	if scene == null:
		push_error("TataWrestlerModel: wrestler_scene is empty.")
		return false
	var candidate := scene.instantiate()
	if not candidate is Node3D:
		push_error("TataWrestlerModel: root of wrestler scene must be Node3D.")
		candidate.queue_free()
		return false
	var found_skeleton := _find_skeleton(candidate)
	var found_skinned_mesh := _has_skinned_mesh(candidate)
	if found_skeleton == null or not found_skinned_mesh:
		push_error("TataWrestlerModel: model must contain Skeleton3D and a skinned MeshInstance3D.")
		candidate.queue_free()
		return false
	var found_animation_player: AnimationPlayer
	if not animation_player_path.is_empty():
		found_animation_player = candidate.get_node_or_null(animation_player_path) as AnimationPlayer
	if found_animation_player == null:
		found_animation_player = _find_animation_player(candidate)
	if found_animation_player == null or found_animation_player.get_animation_list().is_empty():
		push_error("TataWrestlerModel: model must contain an AnimationPlayer with at least one animation clip.")
		candidate.queue_free()
		return false
	if model_instance != null:
		model_instance.queue_free()
	model_instance = candidate
	add_child(model_instance)
	skeleton = found_skeleton
	animation_player = found_animation_player
	return true

func play_animation(animation_name: String, blend_time: float = 0.15) -> bool:
 if animation_player == null:
  return false
 if animation_player.has_animation(animation_name):
  animation_player.play(animation_name, blend_time)
  return true
 var requested := _normalize_clip_name(animation_name)
 for clip in animation_player.get_animation_list():
  if _normalize_clip_name(str(clip)) == requested:
   animation_player.play(str(clip), blend_time)
   return true
 push_warning("TataWrestlerModel: animation not found: " + animation_name)
 return false

func _normalize_clip_name(value: String) -> String:
 var normalized := value.to_lower()
 normalized = normalized.replace("armature|", "")
 normalized = normalized.replace("mixamo.com|", "")
 normalized = normalized.replace("_", "")
 normalized = normalized.replace("-", "")
 normalized = normalized.replace(" ", "")
 return normalized

func _find_skeleton(node: Node) -> Skeleton3D:
	if node is Skeleton3D:
		return node as Skeleton3D
	for child in node.get_children():
		var result := _find_skeleton(child)
		if result != null:
			return result
	return null

func _has_skinned_mesh(node: Node) -> bool:
	if node is MeshInstance3D:
		var mesh_instance := node as MeshInstance3D
		if mesh_instance.mesh != null and mesh_instance.skin != null:
			return true
	for child in node.get_children():
		if _has_skinned_mesh(child):
			return true
	return false

func _find_animation_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node as AnimationPlayer
	for child in node.get_children():
		var result := _find_animation_player(child)
		if result != null:
			return result
	return null