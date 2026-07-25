extends ElectricBox
class_name DoorGenerator

func _ready() -> void:
	electric_range.monitoring=false


func on_mini_game_complete(result:bool)->void:
	if not electric_range.monitoring:return
	super(result)

func scan_stations_and_enemies()->void:
	if not electric_range.monitoring:return
	super()
