extends CharacterBody3D


var detection_area : Area3D
var animation_player : AnimationPlayer
var move_speed : float
var timer : Timer
var move_speed_multiplier : float
var player : Area3D
var is_attached : bool
var is_running : bool


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	detection_area = $DetectionArea
	animation_player = $NexoITCH/AnimationPlayer
	move_speed = 7.0
	timer = $Timer
	move_speed_multiplier = 2.5
	animation_player.play("Idle")
	is_attached = false
	is_running = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if player and not is_attached:
		if not is_running and is_player_looking(45.0):
			is_running = true
			animation_player.play("Walk", -1, move_speed_multiplier)
			print("RUNNING STARTED")
		if is_running:
			var player_pos = Vector3(player.global_position.x, global_position.y, player.global_position.z)
			look_at(player_pos)
			velocity = -global_transform.basis.z * move_speed * move_speed_multiplier
			
			if global_position.distance_to(player_pos) > 2.0:
				move_and_slide()
			else:
				animation_player.play("Idle")
				$CollisionShape3D.disabled = true
				timer.start()
				reparent(player.get_node("../XRCamera3D"))
				position = Vector3(0.0, -1.7, -0.9)
				rotation = Vector3(0.0, PI, 0.0)
				create_tween().tween_property(self, "position:z", -0.45, 0.08)
				is_attached = true
	

func _on_detection_area_area_entered(area: Area3D) -> void:
	if area.is_in_group("player"):
		player = area


func _on_timer_timeout() -> void:
	print("RUNNING ENDED")
	queue_free()
	
	
func is_player_looking(max_angle_degrees: float) -> bool:
	var forward: Vector3 = -player.get_node("../XRCamera3D").global_transform.basis.z
	var to_target: Vector3 = player.get_node("../XRCamera3D").global_position.direction_to(global_position)
	var dot_product: float = forward.dot(to_target)
	
	return dot_product >= cos(deg_to_rad(max_angle_degrees))
