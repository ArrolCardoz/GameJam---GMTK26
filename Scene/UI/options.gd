extends CanvasLayer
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
@onready var key_bind_option: HBoxContainer = %KeyBindOption

func _ready() -> void:
	update_audio_display()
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
			display_option.visible=isVisible
		audio_menu_button.text:
			audio_option.visible=isVisible
		key_binds_menu_button.text:
			key_bind_option.visible=isVisible
