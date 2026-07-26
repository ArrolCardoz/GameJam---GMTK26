extends CanvasLayer
class_name FileUI

@onready var display_file: DisplayFile = %DisplayFile


func _ready() -> void:
	SignalHub.open_file.connect(on_open_file)


func on_open_file(file:File)->void:
	display_file.visible=true
	display_file.title_label.text=file.Title
	display_file.discription_left_label.text=file.DiscriptionLeft
	display_file.discription_right_label.text=file.DiscriptionRight
	if file.texture:display_file.texture_rect.texture=file.texture


func _unhandled_input(event: InputEvent) -> void:
	if((event.get_action_strength("Esc")||
		event.get_action_strength("Use"))
		and display_file.visible):
		get_tree().root.set_input_as_handled()
		display_file.visible=false
		SignalHub.emit_close_file()
