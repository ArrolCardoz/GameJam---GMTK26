extends CharacterBody2D
class_name Player

const BASE_SPEED=200

@export var _speedMultiplyer:float=1.

var _nearest_station:Station

func _process(_delta: float) -> void:
	var movement_vector:Vector2=get_movement_vector()
	movement_vector.normalized()
	velocity=movement_vector * BASE_SPEED*_speedMultiplyer
	move_and_slide()

func _input(event: InputEvent) -> void:
	if(event.is_action_pressed("1")):
		SignalHub.emit_reset_time()
	elif(event.is_action_pressed("2")):
		SignalHub.emit_modify_wait_time(1.1)
	elif(event.is_action_pressed("Use")):
		use_station()

func get_movement_vector()->Vector2:
	var x_movement:float=Input.get_axis("move_left","move_right")
	var y_movement:float=Input.get_axis("move_up","move_down")
	return Vector2(x_movement,y_movement)

func set_nearest_station(S:Station)->void:
	print("STATIION SET")
	_nearest_station=S

func remove_nearest_station(S:Station)->void:
	print("STATIION REMOVED")
	if _nearest_station==S:
		_nearest_station=null

func use_station()->void:
	if is_instance_valid(_nearest_station):
		_nearest_station.use()
