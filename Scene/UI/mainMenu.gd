extends CanvasLayer
class_name MainMenu
const TUTORIAL:PackedScene = preload("uid://263y6kdbdaxs")

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene/Main/Main.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_tutorial_pressed() -> void:
	var tutorial_instance:Tutorial=TUTORIAL.instantiate()
	get_tree().current_scene.add_child(tutorial_instance)


func _on_controls_pressed() -> void:
	visible=false
	%ControlsUI.visible=true
