extends StateBase

#################### PLAYER IDLE #########################

func state_update(_delta: float) -> void:
	entity.velocity.x = 0.0
	entity.velocity.z = 0.0
	if entity.direction != Vector3.ZERO:
		state_machine.switch_to("Run")
		
