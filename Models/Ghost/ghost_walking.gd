extends CharacterBody3D


var detection_area : Area3D
var animation_player : AnimationPlayer
var move_speed : float
var timer : Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	detection_area = $DetectionArea
	animation_player = $NexoITCH/AnimationPlayer
	move_speed = 7.0
	timer = $Timer
	animation_player.play("Idle")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	move_and_slide()
	

func _on_detection_area_area_entered(area: Area3D) -> void:
	if area.is_in_group("player"):
		if timer.is_stopped():
			animation_player.play("Walk")
			velocity = -global_transform.basis.z * move_speed
			timer.start()
			print("WALKING STARTED")


func _on_timer_timeout() -> void:
	print("WALKING ENDED")
	queue_free()
