extends Node3D

@export var sensitivity = 0.002
@export var max_look_angle = 80

var rotation_x = 0.0

func _input(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * sensitivity)

		rotation_x -= event.relative.y * sensitivity
		rotation_x = clamp(rotation_x, deg_to_rad(-max_look_angle), deg_to_rad(max_look_angle))

		rotation.x = rotation_x
