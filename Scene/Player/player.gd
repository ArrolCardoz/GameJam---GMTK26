extends CharacterBody2D
class_name Player

const BASE_SPEED:float=100.
const GROUP_NAME:String="Player"

@onready var item_manager: ItemManager = $ItemManager

@export var _speedMultiplyer:float=1.

var _nearest_station:Station
var _nearest_Items:Array[Item]=[]
var _can_move: bool = true

func _ready() -> void:
	SignalHub.stop_using_station.connect(on_stop_using_station)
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
	if event.is_action_pressed("Use"):
		if _can_move:
			var _nearest_item: Item = get_nearest_item()

			if _nearest_station != null:
				use_station()
			elif _nearest_item != null and not _nearest_Items.is_empty():
				item_manager.pick_item(_nearest_Items[0])
				_nearest_Items.remove_at(0)

			elif _nearest_station.position.distance_to(position)>\
			_nearest_item.position.distance_to(position):
				item_manager.pick_item(_nearest_Items[0])
				_nearest_Items.remove_at(0)
			else :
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

func set_nearest_item(I:Item)->void:
	_nearest_Items.push_back(I)

func remove_nearest_item(I: Item) -> void:
	_nearest_Items.erase(I)

func get_nearest_item()->Item:
	if _nearest_Items.is_empty():
		return null
	_nearest_Items.sort_custom(sort_items)
	if not _nearest_Items[0]:
		return
	return _nearest_Items[0]

func sort_items(a:Item,b:Item)->bool:
	return position.distance_to(a.position)<position.distance_to(b.position)

func on_mini_game_complete(_b:bool)->void:
	_can_move=true

func on_stop_using_station()->void:
	_can_move=true

func on_close_file_cabinate()->void:
	_can_move=true

func modify_movement_multiplyer(muliplyer:float)->void:
	_speedMultiplyer=_speedMultiplyer*muliplyer
