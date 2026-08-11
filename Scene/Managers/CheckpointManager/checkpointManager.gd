extends Node
class_name CheckpointManager

static var _cur_time: float = 0.0
static var max_countdown: float = 60.0

@onready var timer: Timer = %Timer

@export var checkpointGroup:Node2D

var _checkpoints:Array[CheckpointPost]

func _ready() -> void:
	if not is_instance_valid(checkpointGroup):
		assert(false,"CheckpointGroup not initialized")
	for point:CheckpointPost in checkpointGroup.get_children():
		_checkpoints.push_back(point)
	_checkpoints.sort_custom(sort_checkpoints)
	timer.wait_time=max_countdown
	SignalHub.modify_wait_time.connect(on_modify_wait_time)
	SignalHub.reset_time.connect(on_reset_wait_time)
	SignalHub.player_entered_checkpoint.connect(on_player_entered_checkpoint)


func sort_checkpoints(a:CheckpointPost,b:CheckpointPost)->bool:
	if (a._order_id<b._order_id):
		return true
	return false


func _process(_delta: float) -> void:
	_cur_time=timer.time_left


func on_reset_wait_time() -> void:
	timer.start()


func on_modify_wait_time(multiplier: float) -> void:
	var temp:float=max_countdown-timer.time_left
	max_countdown *= multiplier
	temp=max_countdown-temp
	timer.wait_time=temp
	timer.start()
	timer.wait_time=max_countdown

func cycle_checkpoint()->void:
	var temp:CheckpointPost=_checkpoints.front()
	_checkpoints.pop_front()
	_checkpoints.push_back(temp)
	temp=_checkpoints.front()
	SignalHub.emit_update_checkpoint_pointer(temp.position)



func on_player_entered_checkpoint(entered_id:int)->void:
	if _checkpoints.front()._order_id==entered_id:
		SignalHub.emit_reset_time()
		if entered_id==0:
			SignalHub.emit_add_rep()
		cycle_checkpoint()


func _on_timer_timeout() -> void:
	SignalHub.emit_game_over(false)
