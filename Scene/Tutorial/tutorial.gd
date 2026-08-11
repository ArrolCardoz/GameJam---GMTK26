extends CanvasLayer
class_name Tutorial
@onready var tutorial_collection: Control = %TutorialCollection
@onready var previous: Button = %Previous
@onready var next: Button = %Next
@export var button_click_sfx: AudioStreamPlayerComponent

var _pages: Array[Node] = []
var _current_index: int = 0

func _ready() -> void:
	button_click_sfx.play_random()
	for child:Node in tutorial_collection.get_children():
		if child is VBoxContainer:
			_pages.append(child)
	update_pages()

func _on_next_pressed() -> void:
	if _current_index < _pages.size() - 1:
		_current_index += 1
		update_pages()
		button_click_sfx.play_random()
	else:
		get_tree().change_scene_to_file("res://Scene/UI/MainMenu.tscn")


func _on_previous_pressed() -> void:
	if _current_index > 0:
		button_click_sfx.play_random()
		_current_index -= 1
		update_pages()

func update_pages() -> void:
	for i:int in range(_pages.size()):
		var node:VBoxContainer = _pages[i]
		if node:
			node.visible = (i == _current_index)
	previous.disabled = (_current_index == 0)
	next.text = "MainMenu" if (_current_index == _pages.size() - 1) else "Next"
