extends CanvasLayer
class_name PauseMenu

const OFFSCREEN:int=-305
const ANIMATION_TIME:float=0.25
const DELAY_TIME:float=0.1
const BACKGROUND_BLUR:float=0.25

var _is_paused:bool=false
var _button_tween:Tween
var _modulate_tween:Tween
var _buttton_original_pos:Array[Vector2]
var _buttons:Array[Button]
var _using_options:bool=false


const OPTIONS:PackedScene = preload("uid://bdc5p3mjx4hr8")

@onready var resume: Button = %Resume
@onready var controls: Button = %Controls
@onready var main_menu: Button = %MainMenu
@onready var back_ground: Panel = %BackGround
@onready var options: Button = %Options
@onready var options_back_ground: Panel = %OptionsBackGround

func _ready() -> void:
	_buttons=[resume,controls,options,main_menu]
	_buttton_original_pos.resize(_buttons.size())
	SignalHub.esc_pressed.connect(on_esc_pressed)
	SignalHub.option_back_pressed.connect(on_option_back_pressed)
	init_menu()

func _unhandled_input(event: InputEvent) -> void:
	if(event.is_action_pressed("Esc")and not _using_options):
		on_esc_pressed()
		get_tree().root.set_input_as_handled()


func on_esc_pressed()->void:
	_is_paused=!_is_paused
	if(_is_paused):
		pause()
	else: unpause()


func pause()->void:
	reset_tween()
	get_parent().get_tree().paused=true
	_button_tween.tween_property(self,"visible",true,0)
	for i:int in _buttons.size():
		_buttton_original_pos[i]=Vector2.ZERO
	_modulate_tween.tween_property(back_ground,"modulate",Color.WHITE,BACKGROUND_BLUR)
	var step:int=0
	var i:int=0
	for button:Button in _buttons:
		step+=1
		_button_tween.set_parallel(true)
		_button_tween.tween_property(button,"offset_transform_position",_buttton_original_pos[i],ANIMATION_TIME)\
		.set_delay(step*DELAY_TIME).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)
		i+=1


func init_menu()->void:
	visible=false
	reset_tween()
	_modulate_tween.tween_property(back_ground,"modulate",Color.TRANSPARENT,BACKGROUND_BLUR)
	for button:Button in _buttons:
		var move_offscreen_pos:Vector2=Vector2(OFFSCREEN,0)
		_button_tween.set_parallel(true)
		_button_tween.tween_property(button,"offset_transform_position",move_offscreen_pos,0)


func unpause()->void:
	reset_tween()
	get_parent().get_tree().paused=false

	_modulate_tween.tween_property(back_ground,"modulate",Color.TRANSPARENT,BACKGROUND_BLUR)
	var step:int=0
	for button:Button in _buttons:
		step+=1
		var move_offscreen_pos:Vector2=Vector2(OFFSCREEN,0)
		_button_tween.set_parallel(true)
		_button_tween.tween_property(button,"offset_transform_position",move_offscreen_pos,ANIMATION_TIME)\
		.set_delay(step*DELAY_TIME)
	_button_tween.chain().tween_property(self,"visible",false,0)


func reset_tween()->void:
	if(_button_tween&&_button_tween.is_valid()):
		_button_tween.kill()
	if(_modulate_tween&&_modulate_tween.is_valid()):
		_modulate_tween.kill()
	_button_tween=create_tween()
	_modulate_tween=create_tween()


func _on_resume_pressed() -> void:
	on_esc_pressed()


func _on_main_menu_pressed() -> void:
	unpause()
	get_tree().change_scene_to_file("res://Scene/UI/MainMenu.tscn")


func _on_controls_pressed() -> void:
	visible=false
	%ControlsUI.visible=true


func _on_options_pressed() -> void:
	var option_instance:OptionsMenu=OPTIONS.instantiate()
	get_tree().current_scene.add_child(option_instance)
	options_back_ground.visible=true
	_using_options=true

func on_option_back_pressed()->void:
	options_back_ground.visible=false
	_using_options=false
