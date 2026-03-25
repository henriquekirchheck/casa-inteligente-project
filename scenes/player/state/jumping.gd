extends PlayerState

func enter(_previous_state_path := "", _data := {}) -> void:
	player.velocity.y = player.jump_impulse

func physics_update(delta: float) -> void:
	player.velocity.x = player.speed * player.move_input.x
	player.velocity.z = player.speed * player.move_input.z
	player.velocity.y += player.gravity * delta
	player.move_and_slide()

	if player.is_on_floor():
		finished.emit(States.IDLE)
	if player.velocity.y <= 0:
		finished.emit(States.FALLING)
