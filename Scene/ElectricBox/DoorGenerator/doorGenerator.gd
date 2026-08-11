extends ElectricBox
class_name DoorGenerator

static var _num:int=0

@onready var generator_out_sfx: AudioStreamPlayer2DComponent = $GeneratorOutSFX

func _ready() -> void:
	electric_range.monitoring=false
	_num+=1
	SignalHub.door_generator_destroyed.connect(on_door_generator_destroyed)


func on_mini_game_complete(result:bool)->void:
	if not electric_range.monitoring:return
	super(result)

func scan_stations_and_enemies()->void:
	if not electric_range.monitoring:return
	super()

func on_door_generator_destroyed()->void:
	_num-=1
	generator_out_sfx.play_random()
	if _using:use_station_component.monitoring=false
	if _num<1:SignalHub.emit_all_door_generator_destroyed()
