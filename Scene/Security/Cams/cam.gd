extends Node2D
class_name Cam
@onready var camera: Camera2D = $Camera

@export var cam_zoom:float=2.
@onready var remote_transform: RemoteTransform2D = $Camera/RemoteTransform2D


func _ready() -> void:
	camera.zoom=Vector2(cam_zoom,cam_zoom)
