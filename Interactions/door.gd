extends Interactable

var opened: bool = false
var can_trigger_signal: bool = true


func _ready() -> void:
	print(rotation)
	print(global_rotation)


var tween: Tween

func interact() -> void:

	if not can_trigger_signal:
		return

	can_trigger_signal = false

	var target_angle = -90.0 if opened else 90.0

	tween = create_tween()
	tween.tween_property(
		self,
		"rotation_degrees:y",
		rotation_degrees.y + target_angle,
		0.8
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	opened = not opened

	await tween.finished
	can_trigger_signal = true
