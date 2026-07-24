extends Station
class_name ElectricBox

@onready var timer: Timer = $Timer
@onready var electric_range: Area2D = $Electric_range

@export var _cooldown:float
@export var _level_pool:Array[MiniGameLevel]
var _stations_in_range:Array[Station]

func _ready() -> void:
	SignalHub.mini_game_complete.connect(on_mini_game_complete)
	timer.wait_time=_cooldown
	call_deferred("_on_fully_ready")

func _on_fully_ready() -> void:
	print("TESTE")
	scan_stations()

func use()->void:
	if _level_pool.size()<1:return
	scan_stations()
	if _usable:
		var rand_level:MiniGameLevel=_level_pool.pick_random()
		SignalHub.emit_play_mini_game(rand_level)

func on_mini_game_complete(result:bool)->void:
	if result:
		timer.start()
		_usable=false
		for stations:Station in _stations_in_range:
			stations.disable()


func scan_stations()->void:
	var overlapping_areas:Array[Area2D]=electric_range.get_overlapping_areas()
	for areas:Area2D in overlapping_areas:
		if areas.get_parent() is Station:
			_stations_in_range.push_back(areas.get_parent())

func _on_timer_timeout() -> void:
	_usable=true
	for stations:Station in _stations_in_range:
		stations.enable()
