extends CharacterBody3D

@export var translation_speed: float = 1.25

# References
@onready var camera: XRCamera3D = $XROrigin3D/XRCamera3D
@onready var right_hand: Hand = $XROrigin3D/RightHand
@onready var left_hand: Hand = $XROrigin3D/LeftHand
@onready var collision_shape: CollisionShape3D = $CollisionShape3D

# Snap rotation
@export var snap_angle: float = 15.0
@export var rotation_delay: float = 0.3

var rotation_timer: float = 0.0


func _physics_process(delta: float) -> void:

	update_hitbox()

	# -------------------------
	# MOVEMENT - LEFT HAND
	# -------------------------

	var input = left_hand.get_movement_input()

	var forward = -camera.global_basis.z
	var right = camera.global_basis.x

	forward.y = 0
	right.y = 0

	forward = forward.normalized()
	right = right.normalized()

	var direction = forward * input.y + right * input.x

	if direction.length() > 1.0:
		direction = direction.normalized()

	velocity.x = direction.x * translation_speed
	velocity.z = direction.z * translation_speed

	# -------------------------
	# ROTATION - RIGHT HAND
	# -------------------------

	var rotation_input = right_hand.get_rotation_input()

	if abs(rotation_input.x) > 0.7:
		rotation_timer -= delta

		if rotation_timer <= 0:
			rotate_y(-sign(rotation_input.x) * deg_to_rad(snap_angle))
			rotation_timer = rotation_delay
	else:
		rotation_timer = 0.0

	# -------------------------
	# PHYSICS
	# -------------------------

	move_and_slide()


func update_hitbox() -> void:

	# Position de la caméra dans le repère du joueur
	var camera_local = to_local(camera.global_position)

	# La hitbox suit horizontalement la caméra
	collision_shape.position.x = camera_local.x
	collision_shape.position.z = camera_local.z
