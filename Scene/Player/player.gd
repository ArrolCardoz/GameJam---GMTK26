extends CharacterBody2D
class_name Player

const BASE_SPEED=200
const GROUP_NAME="Player"

@export var _speedMultiplyer:float=1.

var _nearest_station:Station
var _can_move: bool = true

func _ready() -> void:
	SignalHub.close_cams.connect(on_close_cams)
	SignalHub.mini_game_complete.connect(on_mini_game_complete)
	SignalHub.close_file_cabinate.connect(on_close_file_cabinate)


func _process(_delta: float) -> void:
	if not _can_move:
		return
	var movement_vector:Vector2=get_movement_vector()
	movement_vector.normalized()
	velocity=movement_vector * BASE_SPEED*_speedMultiplyer
	move_and_slide()

func _input(event: InputEvent) -> void:
	if not _can_move:
		return
	elif(event.is_action_pressed("1")):
		SignalHub.emit_reset_time()
	elif(event.is_action_pressed("2")):
		SignalHub.emit_modify_wait_time(1.1)

func _unhandled_input(event: InputEvent) -> void:
	if(event.is_action_pressed("Use")):
		if _can_move:
			use_station()

func get_movement_vector()->Vector2:
	var x_movement:float=Input.get_axis("move_left","move_right")
	var y_movement:float=Input.get_axis("move_up","move_down")
	return Vector2(x_movement,y_movement)

func set_nearest_station(S:Station)->void:
	_nearest_station=S

func remove_nearest_station(S:Station)->void:
	if _nearest_station==S:
		_nearest_station=null

func use_station()->void:
	if is_instance_valid(_nearest_station):
		get_tree().root.set_input_as_handled()
		_can_move=false
		_nearest_station.use()

func on_mini_game_complete(_b:bool)->void:
	_can_move=true

func on_close_cams()->void:
	_can_move=true

func on_close_file_cabinate()->void:
	_can_move=true
