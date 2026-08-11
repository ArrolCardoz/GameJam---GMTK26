extends ElectricBox
class_name DoorGenerator

static var _num:int=0

@onready var generator_out_sfx: AudioStreamPlayer2DComponent = $GeneratorOutSFX

func _ready() -> void:
	electric_range.monitoring=false
	_num+=1
	SignalHub.door_generator_destroyed.connect(on_door_generator_destroyed)
	super()


func on_mini_game_complete(result:bool)->void:
	if not use_station_component.monitoring:return
	if result and _using and _player.item_manager.has_soda():
		SignalHub.emit_remove_item()
		soda_open_sfx.play_random()
		soda_sfx.play_random()
		await get_tree().create_timer(SODA_TIMER_SECONDS).timeout
		open_box_sfx.play_random()
		electric_off_sfx.play_random()
		on_door_generator_destroyed()
	elif _using:
		_using=false
		open_box_sfx.play_random()

func scan_stations_and_enemies()->void:
	if not electric_range.monitoring:return

func on_door_generator_destroyed()->void:
	_num-=1
	generator_out_sfx.play_random()
	if _using:use_station_component.monitoring=false
	if _num<1:SignalHub.emit_all_door_generator_destroyed()
