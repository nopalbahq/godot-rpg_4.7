extends StateBase

#################### PLAYER RUN #########################

func state_update(delta: float) -> void:
	if entity.direction == Vector3.ZERO:
		state_machine.switch_to("Idle")
		return
	entity.velocity.x = entity.direction.x * entity.speed
	entity.velocity.z = entity.direction.z * entity.speed
	entity.facing_dir = entity.direction.normalized()
	entity.rotate_mesh(delta)
