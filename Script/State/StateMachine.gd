class_name StateMachine
extends Node

@export var initial_state := NodePath()

var current_state: StateBase

func _ready() -> void:
	for child in get_children():
		if child is StateBase:
			child.state_machine = self
			child.entity = get_parent() as Entity
			child.show_info()  # debug, hapus kalau sudah beres

	if initial_state.is_empty():
		push_warning("StateMachine: Initial State belum diisi")
		return
	current_state = get_node_or_null(initial_state) as StateBase
	if current_state:
		current_state.enter()

# Dipanggil oleh Entity, bukan _physics_process sendiri
func update(delta: float) -> void:
	if current_state:
		current_state.state_update(delta)

func switch_to(target_state: String) -> void:
	var next := get_node_or_null(target_state) as StateBase
	if next == null:
		push_warning("StateMachine: tidak ada state '%s'" % target_state)
		return
	if next == current_state:
		return
	if current_state:
		current_state.exit()
	current_state = next
	current_state.enter()
	current_state.show_info()
