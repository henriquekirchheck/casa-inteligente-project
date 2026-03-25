extends PlayerState

func physics_update(delta: float) -> void:
	player.velocity.x = player.speed * 1.5 * player.move_input.x
	player.velocity.z = player.speed * 1.5 * player.move_input.z
	player.velocity.y += player.gravity * delta
	player.move_and_slide()

	if !player.running:
		finished.emit(States.WALKING)
		return
	if not player.is_on_floor():
		finished.emit(States.FALLING)
		return
	if player.jump_pressed:
		finished.emit(States.JUMPING)
		return
	if not player.moving:
		finished.emit(States.IDLE)
		return
