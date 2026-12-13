extends CharacterBody3D

var detection_area: Area3D
var animation_player: AnimationPlayer
var move_speed: float
var timer: Timer


func _ready() -> void:
	detection_area = $DetectionArea
	animation_player = $NexoITCH/AnimationPlayer
	move_speed = 7.0
	timer = $Timer

	animation_player.play("Idle")


func _physics_process(delta: float) -> void:
	move_and_slide()


func _on_detection_area_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		if timer.is_stopped():
			animation_player.play("Walk")
			velocity = -global_transform.basis.z * move_speed
			timer.start()
			print("WALKING STARTED")


func _on_timer_timeout() -> void:
	print("WALKING ENDED")
	queue_free()
