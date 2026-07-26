extends CanvasLayer
class_name ControlsUI

@export var _parent:Node

func _ready() -> void:
	assert(_parent)

func _on_button_pressed() -> void:
	_parent.visible=true
	visible=false
