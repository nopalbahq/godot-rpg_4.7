class_name Entity
extends CharacterBody3D

#Signals
signal health_changed(current: int, max_value: int)
signal damaged(amount: int, source: Node3D)
signal died

@export var speed := 5.0
@export var mesh: Node3D
@export var turn_speed := 12.0  # 0 = instan
@export_range(-180.0, 180.0) var mesh_yaw_offset_deg := 0.0
@export var max_health : int = 100

var is_dead : bool = false
var hit_direction : Vector3 = Vector3.ZERO

var current_health: int:
	set(new_value):
		current_health = clampi(new_value, 0, max_health)
		health_changed.emit(current_health, max_health)

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var facing_dir := Vector3.BACK
var direction := Vector3.ZERO  # arah gerak dunia, diisi tiap frame

@onready var state_machine: StateMachine = $StateMachine

func _ready() -> void:
	current_health = max_health

func _physics_process(delta: float) -> void:
	direction = get_move_dir()
	apply_gravity(delta)
	state_machine.update(delta)
	move_and_slide()

# Virtual: Player membaca input, Enemy nanti membaca AI
#region DIRECTION
func get_move_dir() -> Vector3:
	return Vector3.ZERO

func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta

func rotate_mesh(delta: float) -> void:
	if mesh == null:
		return
	var target_yaw := atan2(-facing_dir.x, -facing_dir.z) + deg_to_rad(mesh_yaw_offset_deg)
	if turn_speed <= 0.0:
		mesh.global_rotation.y = target_yaw
	else:
		var t := 1.0 - exp(-turn_speed * delta)
		mesh.global_rotation.y = lerp_angle(mesh.global_rotation.y, target_yaw, t)
		
#endregion

#region GAMEPLAY STAT
########### GAMEPLAY STAT #############
func apply_damage(amount: int, source: Node3D = null) -> void:
	if is_dead or amount <= 0:
		return
	current_health -= amount
	if source:
		hit_direction = (global_position - source.global_position) * Vector3(1, 0, 1)
		hit_direction = hit_direction.normalized()
	damaged.emit(amount, source)
	print(name, " kena ", amount, " damage. HP = ", current_health)  # debug

	if current_health <= 0:
		is_dead = true
		died.emit()
		_on_died()
	elif state_machine.has_node("Hurt"):
		state_machine.switch_to("Hurt")

func add_health(value: int) -> void:
	if not is_dead:
		current_health += value

# Virtual: Enemy bisa queue_free(), Player nanti pindah ke state Dead
func _on_died() -> void:
	pass

#endregion
