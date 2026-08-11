extends CanvasLayer
class_name MainMenu
@onready var button_click_sfx: AudioStreamPlayerComponent = $ButtonClickSfx

func _on_start_pressed() -> void:
	button_click_sfx.play_random()
	get_tree().change_scene_to_file("res://Scene/Main/Main.tscn")


func _on_quit_pressed() -> void:
	button_click_sfx.play_random()
	get_tree().quit()


func _on_tutorial_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene/Tutorial/Tutorial.tscn")


func _on_button_pressed() -> void:
	button_click_sfx.play_random()
	visible=false
	%ControlsUI.visible=true
