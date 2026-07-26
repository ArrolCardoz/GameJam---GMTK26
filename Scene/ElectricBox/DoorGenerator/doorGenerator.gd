extends ElectricBox
class_name DoorGenerator

static var _num:int=0

func _ready() -> void:
	electric_range.monitoring=false
	_num+=1
	print(_num)
	SignalHub.door_generator_destroyed.connect(on_door_generator_destroyed)


func on_mini_game_complete(result:bool)->void:
	if not electric_range.monitoring:return
	super(result)

func scan_stations_and_enemies()->void:
	if not electric_range.monitoring:return
	super()

func on_door_generator_destroyed()->void:
	_num-=1
	print(_num)
	if _num<1:SignalHub.emit_all_door_generator_destroyed()
