class_name CameraRig
extends Node3D

@export var input: InputComponent

@export_group("Camera Settings")
@export_range(0.01, 1.0, 0.01) var mouse_sensitivity: float = 0.15
@export var tilt_limit: float = deg_to_rad(75.0)
@export var camera_height: float = 1.8
@export var spring_arm_length: float = 6.0
@export var min_camera_distance: float = 0.2

@onready var _camera_pivot: Node3D = %CameraPivot
@onready var _spring_arm: SpringArm3D = %SpringArm3D

func _ready() -> void:
	position.y = camera_height
	_spring_arm.spring_length = spring_arm_length

func _process(_delta: float) -> void:
	if not input:
		return
	var look: Vector2 = input.consume_look_delta()
	var sens: float = mouse_sensitivity * 0.01
	_camera_pivot.rotation.y -= look.x * sens
	_camera_pivot.rotation.x = clampf(_camera_pivot.rotation.x + look.y * sens, -tilt_limit, tilt_limit)

func get_planar_basis() -> Basis:
	return Basis(Vector3.UP, _camera_pivot.global_rotation.y)
