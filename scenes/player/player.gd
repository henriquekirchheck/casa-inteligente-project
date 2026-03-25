extends CharacterBody3D
class_name Player

@export var speed := 4.0
@export var gravity := -18.0
@export var jump_impulse := 5.0

@onready var camera: Camera3D = $Camera3D

var _move_input: Vector3 = Vector3.ZERO
var move_input: Vector3:
	get:
		return _move_input
var jump_pressed: bool:
	get:
		return Input.is_action_just_pressed("jump")
var moving: bool:
	get:
		return not move_input.is_zero_approx()
		
var running: bool:
	get:
		return Input.is_action_pressed("run")

func _physics_process(_delta: float) -> void:
	var input = Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_backward") - Input.get_action_strength("move_forward")
	)
	var yaw = camera.global_transform.basis.get_euler().y
	var dir = Vector3(input.x, 0, input.y)
	_move_input = dir.rotated(Vector3.UP, yaw).normalized()
	
	for i in get_slide_collision_count():
		var c = get_slide_collision(i)
		if c.get_collider() is RigidBody3D:
			c.get_collider().apply_central_impulse(-c.get_normal() * 1.0)
