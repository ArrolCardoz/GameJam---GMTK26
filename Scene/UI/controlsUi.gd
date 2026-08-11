extends CanvasLayer
class_name ControlsUI

@export var _parent:Node
@onready var button_click_sfx: AudioStreamPlayerComponent = $ButtonClickSfx

func _ready() -> void:
	assert(_parent)

func _on_button_pressed() -> void:
	button_click_sfx.play_random()
	_parent.visible=true
	visible=false
