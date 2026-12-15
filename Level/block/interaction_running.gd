
extends Area3D

@export var ghost_scene: PackedScene
@export var spawn_point: Node3D
@export var light_switch: Node

var triggered := false


func _ready() -> void:
	light_switch.switch_toggled.connect(_on_switch_toggled)


func _on_switch_toggled(is_on: bool) -> void:

	if not is_on or triggered:
		return

	var level = get_tree().current_scene

	if level.has_method("spawn_ghost"):

		var spawn_transform = spawn_point.global_transform if spawn_point else global_transform

		level.spawn_ghost(ghost_scene, spawn_transform)

		triggered = true
