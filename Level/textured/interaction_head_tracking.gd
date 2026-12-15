extends Area3D

@export var ghost_scene: PackedScene
@export var spawn_point: Node3D
@export var door: Node

var triggered := false


func _ready() -> void:
	door.door_opened.connect(_on_door_opened)


func _on_door_opened() -> void:

	if triggered:
		return

	triggered = true

	await get_tree().create_timer(1.0).timeout

	var level = get_tree().current_scene

	if level.has_method("spawn_ghost"):

		var spawn_transform = spawn_point.global_transform if spawn_point else global_transform

		level.spawn_ghost(ghost_scene, spawn_transform)
