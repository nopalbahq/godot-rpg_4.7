class_name Player
extends Entity

@onready var camera_rig: SpringArm3D = $SpringArm3D

var _move_yaw := 0.0

func _ready() -> void:
	super()
	add_to_group("Player")  # untuk dicari Enemy nanti

func get_move_dir() -> Vector3:
	# Free look (klik kanan): yaw dibekukan, arah jalan ter-lock
	if not camera_rig.is_rotating:
		_move_yaw = camera_rig.global_rotation.y
	var input := Input.get_vector("Left _A", "Right_D", "Forward_W", "Backward_S")
	return Basis(Vector3.UP, _move_yaw) * Vector3(input.x, 0.0, input.y)
	
#DEBUG
#func _unhandled_input(event: InputEvent) -> void:  # TEST, hapus setelah beres
	#if event.is_action_pressed("ui_accept"):
		#apply_damage(10)
