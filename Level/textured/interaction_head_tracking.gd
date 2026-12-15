extends Area3D

@export var ghost_scene: PackedScene
@export var spawn_point: Node3D

var triggered := false


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		if triggered:
			return

		var level = get_tree().current_scene

		if level.has_method("spawn_ghost"):
			var spawn_transform = spawn_point.global_transform if spawn_point else global_transform

			level.spawn_ghost(ghost_scene, spawn_transform)
			triggered = true
