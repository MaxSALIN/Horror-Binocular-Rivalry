
extends Interactable

signal switch_toggled(is_on: bool)

@export var opened: bool = false
@export var press_angle: float = 15.0
@export var button: Node3D

@export_group("Lights")
@export var light_on: Node3D
@export var light_off: Node3D

var can_trigger_signal: bool = true
var tween: Tween
var already_used: bool = false
var initial_rotation: Vector3

func update_lights() -> void:
	if not already_used:
		if light_on:
			light_on.visible = opened

		if light_off:
			light_off.visible = not opened


func _ready() -> void:

	if button == null:
		push_error("Bouton non assigné !")
		return

	initial_rotation = button.rotation_degrees

	if opened:
		button.rotation_degrees = initial_rotation - Vector3(press_angle, 0, 0)


func interact() -> void:

	if not can_trigger_signal or button == null:
		return

	can_trigger_signal = false
	opened = not opened

	var target_rotation = initial_rotation

	if opened:
		target_rotation -= Vector3(press_angle, 0, 0)

	tween = create_tween()

	tween.tween_property(
		button,
		"rotation_degrees",
		target_rotation,
		0.15
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	update_lights()
	already_used = true 


	switch_toggled.emit(opened)

	await tween.finished

	can_trigger_signal = true
