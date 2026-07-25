extends Station
class_name ElectricBox

const ALERT_OFFEST:Vector2=Vector2(0.,32.)

@onready var timer: Timer = $Timer
@onready var electric_range: Area2D = $Electric_range

@export var _cooldown:float
@export var _level_pool:Array[MiniGameLevel]

var _stations_in_range:Array[Station]
var _enemies_in_range:Array[CommonEnemy]
var _player:Player
var _using:bool=false

func _ready() -> void:
	SignalHub.mini_game_complete.connect(on_mini_game_complete)
	timer.wait_time=_cooldown
	acquire_player()
	call_deferred("_on_fully_ready")

func _on_fully_ready() -> void:
	scan_stations_and_enemies()

func use()->void:
	if _level_pool.size()<1:return
	if _usable:
		_using=true
		var rand_level:MiniGameLevel=_level_pool.pick_random()
		acquire_player()
		SignalHub.emit_play_mini_game(rand_level,_player._minigame_energy)

func on_mini_game_complete(result:bool)->void:
	if result and _using:
		_using=false
		scan_stations_and_enemies()
		timer.start()
		_usable=false
		for stations:Station in _stations_in_range:
			stations.disable()
		for enemies:CommonEnemy in _enemies_in_range:
			enemies.investigate(position+ALERT_OFFEST)
			print(enemies)


func scan_stations_and_enemies()->void:
	var overlapping_areas:Array[Area2D]=electric_range.get_overlapping_areas()
	print(overlapping_areas)
	for areas:Area2D in overlapping_areas:
		if areas.get_parent() is Station:
			_stations_in_range.push_back(areas.get_parent())
		elif areas.get_parent() is CommonEnemy:
			_enemies_in_range.push_back(areas.get_parent())
	print(_enemies_in_range)

func acquire_player() -> void:
	if not (_player):
		_player = get_tree().get_first_node_in_group(Player.GROUP_NAME)

func _on_timer_timeout() -> void:
	_usable=true
	for stations:Station in _stations_in_range:
		stations.enable()
