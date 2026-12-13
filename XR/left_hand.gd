extends Hand

func get_movement_input() -> Vector2:


	return get_vector2("primary")


"""
func _physics_process(delta: float) -> void:

	var origin = get_parent_node_3d()

	if is_button_pressed("primary"):
		var pos = get_vector2("primary")

		# Movement
		var camera_forward = -camera.global_basis.z
		var camera_side = camera.global_basis.x
		camera_forward.y = 0
		camera_side.y = 0
		camera_forward = camera_forward.normalized()
		camera_side = camera_side.normalized()
		
		var direction = camera_forward * pos.y + camera_side * pos.x
		origin.global_position += direction * translation_speed * delta
"""
