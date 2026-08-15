extends CanvasLayer
class_name OptionsMenu
@onready var master_volume_slider: HSlider = %MasterVolumeSlider
@onready var music_volume_slider: HSlider = %MusicVolumeSlider
@onready var sfx_volume_slider: HSlider = %SFXVolumeSlider
@onready var ambiance_volume_slider: HSlider = %AmbianceVolumeSlider

@onready var options_menu: HBoxContainer = %OptionsMenu
@onready var display_menu_button: Button = %DisplayMenuButton
@onready var audio_menu_button: Button = %AudioMenuButton
@onready var key_binds_menu_button: Button = %KeyBindsMenuButton

@onready var display_option: HBoxContainer = %DisplayOption
@onready var audio_option: VBoxContainer = %AudioOption
@onready var key_bind_option: VBoxContainer = %KeyBindOption

@onready var display_option_button: OptionButton = %DisplayOptionButton
@onready var display_apply_buttton: Button = %DisplayApplyButtton


enum DISPLAY_MODE{
	WINDOWED=0,
	FULLSCREEN=1
}
func _ready() -> void:
	update_audio_display()
	set_current_window_mode()
	master_volume_slider.value_changed.connect(on_audio_slider_changed.bind("Master"))
	music_volume_slider.value_changed.connect(on_audio_slider_changed.bind("Music"))
	sfx_volume_slider.value_changed.connect(on_audio_slider_changed.bind("SFX"))
	ambiance_volume_slider.value_changed.connect(on_audio_slider_changed.bind("Ambiance"))
	display_menu_button.pressed.connect(on_menu_button_toggled.bind(display_menu_button.text))
	audio_menu_button.pressed.connect(on_menu_button_toggled.bind(audio_menu_button.text))
	key_binds_menu_button.pressed.connect(on_menu_button_toggled.bind(key_binds_menu_button.text))



func update_audio_display()->void:
	master_volume_slider.value=get_bus_volume_percent("Master")
	music_volume_slider.value=get_bus_volume_percent("Music")
	sfx_volume_slider.value=get_bus_volume_percent("SFX")
	ambiance_volume_slider.value=get_bus_volume_percent("Ambiance")


func get_bus_volume_percent(bus_name:String)->float:
	var bus_index:int=AudioServer.get_bus_index(bus_name)
	var volume_db:float=AudioServer.get_bus_volume_db(bus_index)
	return db_to_linear(volume_db)

func set_bus_volume_percent(bus_name:String,percent:float)->void:
	var bus_index:int=AudioServer.get_bus_index(bus_name)
	var volume_db:float=linear_to_db(percent)
	AudioServer.set_bus_volume_db(bus_index,volume_db)
	print(bus_name," ",volume_db," ",percent)

func on_audio_slider_changed(value:float,bus_name:String)->void:
	set_bus_volume_percent(bus_name,value)


func on_menu_button_toggled(button_name:String) -> void:
	for button:Button in options_menu.get_children():
		var isPressedButton:bool= button.text==button_name
		button.button_pressed=isPressedButton
		set_menu_visibility(button.text,isPressedButton)

func set_menu_visibility(menu:String,isVisible:bool)->void:
	print(menu," ",isVisible)
	match menu:
		display_menu_button.text:
			set_current_window_mode()
			display_option.visible=isVisible
		audio_menu_button.text:
			audio_option.visible=isVisible
		key_binds_menu_button.text:
			key_bind_option.visible=isVisible

func set_current_window_mode()->void:
	var mode:DisplayServer.WindowMode= DisplayServer.window_get_mode()
	match mode:
		DisplayServer.WindowMode.WINDOW_MODE_FULLSCREEN:
			display_option_button.selected=DISPLAY_MODE.FULLSCREEN
		DisplayServer.WindowMode.WINDOW_MODE_WINDOWED:
			display_option_button.selected=DISPLAY_MODE.WINDOWED


func _on_display_apply_buttton_pressed() -> void:
		match display_option_button.selected:
			DISPLAY_MODE.WINDOWED:
				DisplayServer.window_set_mode(DisplayServer.WindowMode.WINDOW_MODE_WINDOWED)
			DISPLAY_MODE.FULLSCREEN:
				DisplayServer.window_set_mode(DisplayServer.WindowMode.WINDOW_MODE_FULLSCREEN)
			_:
				DisplayServer.window_set_mode(DisplayServer.WindowMode.WINDOW_MODE_WINDOWED)


func _on_back_button_pressed() -> void:
	SignalHub.emit_option_back_pressed()
	queue_free()
