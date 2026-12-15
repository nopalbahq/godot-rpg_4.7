extends SpringArm3D

@export var rotate_sensitivity := 0.005
@export var min_zoom := 5.0
@export var max_zoom := 20.0
@export var zoom_step := 1.0
@export var zoom_smooth := 8.0
@export var follow_height := 1.0
@export var _target_length := 12.0

var is_rotating := false
var _target: CollisionObject3D

var _rotating := false

func _ready() -> void:
	#spring_length = _target_length
	_target = get_parent() as CollisionObject3D
	top_level = true
	add_excluded_object(_target.get_rid())
	spring_length = _target_length
	
func _physics_process(delta: float) -> void:
	global_position = _target.global_position + Vector3.UP * follow_height
	spring_length = lerpf(spring_length, _target_length, 1.0 - exp(-zoom_smooth * delta))

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		match event.button_index:
			MOUSE_BUTTON_RIGHT:
				_rotating = event.pressed
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED if _rotating else Input.MOUSE_MODE_VISIBLE
			MOUSE_BUTTON_WHEEL_UP:
				_target_length = clampf(_target_length - zoom_step, min_zoom, max_zoom)
			MOUSE_BUTTON_WHEEL_DOWN:
				_target_length = clampf(_target_length + zoom_step, min_zoom, max_zoom)
	elif event is InputEventMouseMotion and _rotating:
		rotation.y -= event.relative.x * rotate_sensitivity

func _process(delta: float) -> void:
	spring_length = lerpf(spring_length, _target_length, 1.0 - exp(-zoom_smooth * delta))
