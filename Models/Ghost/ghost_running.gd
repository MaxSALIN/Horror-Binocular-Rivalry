
extends CharacterBody3D

var detection_area: Area3D
var animation_player: AnimationPlayer
var move_speed: float
var timer: Timer
var move_speed_multiplier: float
var player: CharacterBody3D
var camera: XRCamera3D
var is_attached: bool
var is_running: bool


func _ready() -> void:
	detection_area = $DetectionArea
	animation_player = $NexoITCH/AnimationPlayer
	move_speed = 7.0
	timer = $Timer
	move_speed_multiplier = 2.5

	animation_player.play("Idle")
	is_attached = false
	is_running = false


func _physics_process(delta: float) -> void:
	if player and is_instance_valid(player) and not is_attached:

		if not is_running and is_player_looking(45.0):
			is_running = true
			animation_player.play("Walk", -1, move_speed_multiplier)
			print("RUNNING STARTED")

		if is_running:
			var player_pos = Vector3(
				player.global_position.x,
				global_position.y,
				player.global_position.z
			)

			look_at(player_pos)
			velocity = -global_transform.basis.z * move_speed * move_speed_multiplier

			if global_position.distance_to(player_pos) > 2.0:
				move_and_slide()

			else:
				animation_player.play("Idle")
				$CollisionShape3D.disabled = true

				timer.start()

				reparent(camera)

				position = Vector3(0.0, -1.85, -0.7)
				rotation = Vector3(0.0, PI, 0.0)

				create_tween().tween_property(
					self, "position:z", -0.45, 0.15
				)

				is_attached = true


func _on_detection_area_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player = body
		camera = player.find_child("XRCamera3D", true, false)
		print("PLAYER DETECTED")


func _on_detection_area_body_exited(body: Node3D) -> void:
	if body == player and not is_running:
		player = null
		camera = null


func _on_timer_timeout() -> void:
	print("RUNNING ENDED")
	queue_free()


func is_player_looking(max_angle_degrees: float) -> bool:
	if not camera or not is_instance_valid(camera):
		return false

	var forward: Vector3 = -camera.global_transform.basis.z
	var to_target: Vector3 = camera.global_position.direction_to(global_position)

	var dot_product: float = forward.dot(to_target)

	return dot_product >= cos(deg_to_rad(max_angle_degrees))
