extends Node3D

@export var ghost_head_tracking: PackedScene
@export var ghost_walking: PackedScene
@export var ghost_running: PackedScene

@onready var spawned_ghosts = $Ghosts


func spawn_ghost(scene: PackedScene, spawn_transform: Transform3D) -> void:
	if scene == null:
		return

	var ghost = scene.instantiate()

	spawned_ghosts.add_child(ghost)
	ghost.global_transform = spawn_transform
	ghost.scale = Vector3(0.2, 0.2, 0.2)
