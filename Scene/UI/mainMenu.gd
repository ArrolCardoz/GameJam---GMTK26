extends CanvasLayer
class_name MainMenu
const TUTORIAL:PackedScene = preload("uid://263y6kdbdaxs")
const OPTIONS:PackedScene = preload("uid://bdc5p3mjx4hr8")
@onready var main_menu_pannel: PanelContainer = $MainMenuPannel

func _ready() -> void:
	SignalHub.option_back_pressed.connect(on_option_back_pressed)

func on_option_back_pressed()->void:
	main_menu_pannel.visible=true

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene/Main/Main.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_tutorial_pressed() -> void:
	var tutorial_instance:TutorialMenu=TUTORIAL.instantiate()
	get_tree().current_scene.add_child(tutorial_instance)
	main_menu_pannel.visible=false


func _on_controls_pressed() -> void:
	visible=false
	%ControlsUI.visible=true


func _on_options_pressed() -> void:
	var option_instance:OptionsMenu=OPTIONS.instantiate()
	get_tree().current_scene.add_child(option_instance)
	main_menu_pannel.visible=false
