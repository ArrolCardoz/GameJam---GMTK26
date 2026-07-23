extends Node2D

@onready var camera: Camera2D = $Camera

@export var cam_zoom:float=2.


func _ready() -> void:
	camera.zoom=Vector2(cam_zoom,cam_zoom)
