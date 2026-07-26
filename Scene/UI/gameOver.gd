extends CanvasLayer
class_name GameOver

@onready var label: Label = %Label

func _ready() -> void:
	SignalHub.game_over.connect(on_game_over)


func on_game_over(result:bool)->void:
	visible=true
	get_tree().paused=true
	var string:String="You Win!!"if result else "You Lose"
	label.text=string


func _on_main_menu_pressed() -> void:
	get_tree().paused=false
	get_tree().change_scene_to_file("res://Scene/UI/MainMenu.tscn")
