extends CanvasLayer
@onready var master_volume_slider: HSlider = %MasterVolumeSlider
@onready var music_volume_slider: HSlider = %MusicVolumeSlider
@onready var sfx_volume_slider: HSlider = %SFXVolumeSlider
@onready var ambiance_volume_slider: HSlider = %AmbianceVolumeSlider


func _ready() -> void:
	update_display()
	master_volume_slider.value_changed.connect(on_audio_slider_changed.bind("Master"))
	music_volume_slider.value_changed.connect(on_audio_slider_changed.bind("Music"))
	sfx_volume_slider.value_changed.connect(on_audio_slider_changed.bind("SFX"))
	ambiance_volume_slider.value_changed.connect(on_audio_slider_changed.bind("Ambiance"))


func update_display()->void:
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
