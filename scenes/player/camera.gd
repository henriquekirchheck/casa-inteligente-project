extends Camera3D


@export var sensitivity := 0.005
@export var min_pitch := deg_to_rad(-80)
@export var max_pitch := deg_to_rad(80)

var yaw := 0.0
var pitch := 0.0

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var mouse_delta = event.relative
		yaw -= mouse_delta.x * sensitivity
		pitch -= mouse_delta.y * sensitivity
		pitch = clamp(pitch, min_pitch, max_pitch)

		rotation.y = yaw
		rotation.x = pitch
