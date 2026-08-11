extends CharacterBody2D
class_name Player

const BASE_SPEED:float=150.
const GROUP_NAME:String="Player"

@onready var item_manager: ItemManager = $ItemManager
@onready var animation_component: AnimationComponent = $AnimationComponent
@onready var rep_manager: RepManager = $RepManager
@export var _speedMultiplyer:float=1.
@onready var goal_pointer: Sprite2D = %GoalPointer
@onready var walking_sfx: AudioStreamPlayerComponent = $WalkingSFX

var _nearest_station:Station
var _nearest_Items:Array[Item]=[]
var _can_move: bool = true
var _minigame_energy:int=5
var _is_rep_immunity:bool=false
var _next_checkpoint_pos:Vector2=Vector2.ZERO

func _ready() -> void:
	walking_sfx.stream_paused=true
	SignalHub.stop_using_station.connect(on_stop_using_station)
	SignalHub.mini_game_complete.connect(on_mini_game_complete)
	SignalHub.close_file_cabinate.connect(on_close_file_cabinate)
	SignalHub.add_rep.connect(on_add_rep)
	SignalHub.remove_rep.connect(on_remove_rep)
	SignalHub.update_checkpoint_pointer.connect(on_update_checkpoint_pointer)


func _process(_delta: float) -> void:
	if not _can_move:
		animation_component.playIdel()
		return

	update_movement_vector()
	update_checkpoint_pointer()




func _input(event: InputEvent) -> void:
	if not _can_move:
		return
	elif(event.is_action_pressed("1")):
		SignalHub.emit_reset_time()
	elif(event.is_action_pressed("2")):
		SignalHub.emit_modify_wait_time(1.1)
	elif event.is_action_pressed("UseItem"):
		item_manager.use()

	elif event.is_action_pressed("DropItem"):
		item_manager.drop_item()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Use"):
		if not _can_move: return

		var valid_station:Station= _nearest_station\
		 if (_nearest_station != null and _nearest_station._usable) else null
		var _nearest_item: Item = get_nearest_item()

		if valid_station == null and _nearest_item == null:
			return

		elif valid_station == null and _nearest_item != null:
			item_manager.pick_item(_nearest_item)
			_nearest_Items.erase(_nearest_item)

		elif _nearest_item == null and valid_station != null:
			use_station()

		else:
			var dist_to_station: float = valid_station.global_position.distance_to(global_position)
			var dist_to_item: float = _nearest_item.global_position.distance_to(global_position)

			if dist_to_item < dist_to_station:
				item_manager.pick_item(_nearest_item)
				_nearest_Items.erase(_nearest_item)
			else:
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
		walking_sfx.stop()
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
	if _b:
		_minigame_energy+=5
		await get_tree().create_timer(ElectricBox.SODA_TIMER_SECONDS).timeout

	_can_move=true


func on_stop_using_station()->void:
	_can_move=true

func on_close_file_cabinate()->void:
	_can_move=true

func modify_movement_multiplyer(muliplyer:float)->void:
	_speedMultiplyer=_speedMultiplyer*muliplyer

func on_add_rep()->void:
	rep_manager.add_rep()

func on_remove_rep()->void:
	if(_is_rep_immunity):return
	rep_manager.remove_rep()

func set_immunity(b:bool)->void:
	_is_rep_immunity=b

func on_update_checkpoint_pointer(new_point:Vector2)->void:
	_next_checkpoint_pos=new_point

func update_movement_vector()->void:
	var movement_vector:Vector2 = get_movement_vector()

	if movement_vector != Vector2.ZERO:
		if not walking_sfx.playing:
			walking_sfx.play()
		movement_vector = movement_vector.normalized()
		velocity = movement_vector * BASE_SPEED * _speedMultiplyer

		animation_component.update_animation_and_direction(movement_vector)
		move_and_slide()
	else:
		if walking_sfx.playing:
			walking_sfx.stop()
		velocity = Vector2.ZERO
		if animation_component.animated_sprite.animation=="Drink" and \
		animation_component.animated_sprite.is_playing():return
		animation_component.playIdel()

func update_checkpoint_pointer()->void:
	var radians_to_goal:float=((_next_checkpoint_pos - global_position).angle())/TAU
	goal_pointer.material.set_shader_parameter("_rotation_degrees",radians_to_goal)
