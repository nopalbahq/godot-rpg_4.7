class_name StateBase
extends Node

var state_machine : StateMachine
#var player_character : CharacterBody3D
var entity: Entity

func enter():
	pass
	
func exit():
	pass
	
func state_update(delta: float):
	pass

func show_info():
	print(name, "/",entity, "/", state_machine)
