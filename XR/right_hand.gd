extends Hand

var area: Area3D

var ray
var collision
var target
var parent_target

func get_rotation_input() -> Vector2:

	if is_button_pressed("primary"):
		return get_vector2("primary")

	return Vector2.ZERO
	
func _ready() -> void:
	area = $Area3D
	
	ray = $Area3D/RayCast3D/Ray
	ray.hide()
	collision = $Area3D/RayCast3D/Collision
	collision.hide()
	
func get_interactable(node: Object) -> Interactable:
	while node != null:
		if node is Interactable:
			return node
		if node is Node:
			node = node.get_parent()
		else:
			break
	return null
	
func _physics_process(delta: float) -> void:


	if ray.is_visible() and $Area3D/RayCast3D.is_colliding():

		var collider = $Area3D/RayCast3D.get_collider()
		var interactable = get_interactable(collider)
		if interactable:
			collision.global_position = $Area3D/RayCast3D.get_collision_point()
			collision.show()
		else:
			collision.hide()

	else:
		collision.hide()


func _on_button_pressed(action_name: String) -> void:

	if action_name == "trigger_click":
		var collider = $Area3D/RayCast3D.get_collider()
		var interactable = get_interactable(collider)

		if interactable:
			interactable.interact()
