extends PlayerState

func enter(_previous_state_path := "", _data := {}) -> void:
	player.velocity.x = 0.0
	player.velocity.z = 0.0

func physics_update(delta: float) -> void:
	player.velocity.y += player.gravity * delta
	player.move_and_slide()

	if not player.is_on_floor():
		finished.emit(States.FALLING)
		return
	if player.jump_pressed:
		finished.emit(States.JUMPING)
		return
	if player.moving:
		finished.emit(States.WALKING)
		return
