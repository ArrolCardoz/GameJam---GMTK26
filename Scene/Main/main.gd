extends Node
class_name Main

@onready var sub_viewport: SubViewport = %SubViewport
@onready var sub_viewport_2: SubViewport = %SubViewport2

func _ready() -> void:
	sub_viewport_2.world_2d=sub_viewport.world_2d
