extends SubViewportContainer
class_name CamViewport

@onready var sub_viewport: SubViewport = %SubViewport
@onready var camera: Camera2D = %Camera


func _ready() -> void:
	sub_viewport.size=(get_viewport().get_visible_rect().size)/2
