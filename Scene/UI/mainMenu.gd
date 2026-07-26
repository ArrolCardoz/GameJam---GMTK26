extends CanvasLayer
class_name MainMenu

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene/Main/Main.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_tutorial_pressed() -> void:
		get_tree().change_scene_to_file("res://Scene/Tutorial/Tutorial.tscn")


func _on_button_pressed() -> void:
	visible=false
	%ControlsUI.visible=true
