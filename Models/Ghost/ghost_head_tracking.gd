extends CharacterBody3D


var player : CharacterBody3D
var head : BoneAttachment3D
var detection_area : Area3D
var ray : RayCast3D
var animation_player : AnimationPlayer
var look_modifier: LookAtModifier3D
var look_speed : float


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	head = $NexoITCH/char_grp/rig/Skeleton3D/Head
	detection_area = $DetectionArea
	ray = $NexoITCH/char_grp/rig/Skeleton3D/Head/RayCast3D
	animation_player = $NexoITCH/AnimationPlayer
	look_modifier = $NexoITCH/char_grp/rig/Skeleton3D/LookAtModifier3D
	animation_player.play("Idle")
	look_modifier.influence = 0.0
	look_speed = 1.5
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if player and has_line_of_sight(player):
		var cam = player.get_node("XROrigin3D/XRCamera3D")
		look_modifier.target_node = look_modifier.get_path_to(cam)
	
		look_modifier.influence = move_toward(look_modifier.influence, 1.0, delta * look_speed)
		
		await get_tree().create_timer(5.0).timeout
		queue_free()
	else:
		look_modifier.influence = move_toward(look_modifier.influence, 0.0, delta * look_speed)
		
		

func has_line_of_sight(target: Node3D) -> bool:

	var cam = target.get_node("XROrigin3D/XRCamera3D")

	# Position de la caméra dans le repère local du RayCast
	var local_target = ray.to_local(cam.global_position)

	ray.target_position = local_target

	ray.force_raycast_update()

	if ray.is_colliding():
		var collider = ray.get_collider()

		#print("Collision avec : ", collider.name)

		return collider == target

	return false



func _on_detection_area_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player = body
		print("PLAYER IN")


func _on_detection_area_body_exited(body: Node3D) -> void:
	if body == player:
		player = null
		print("PLAYER OUT")
