# © 2026 GGBond2424648901 · Personal, noncommercial study only. See LICENSE.md.
extends Node3D
## 挂到场景中央的空 Node3D。相机从半径 radius 处环绕，不修改原场景物件。
@export_range(1.0, 100.0) var radius := 12.0
@export_range(0.0, 50.0) var height := 5.0
@export_range(-45.0, 45.0) var degrees_per_second := 9.0

func _ready() -> void:
	var camera := Camera3D.new()
	add_child(camera)
	camera.position = Vector3(0, height, radius)
	camera.look_at(global_position)
	camera.make_current()

func _process(delta: float) -> void:
	rotate_y(deg_to_rad(degrees_per_second) * delta)