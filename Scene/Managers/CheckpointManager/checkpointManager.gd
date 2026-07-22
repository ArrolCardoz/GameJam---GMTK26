extends Node
class_name CheckpointManager

static var _cur_time: float = 0.0
static var max_countdown: float = 15.0

@onready var timer: Timer = %Timer

@export var checkpointGroup:Node

var _checkpoints:Array[CheckpointPost]

func _ready() -> void:
	for point in checkpointGroup.get_children():
		_checkpoints.push_back(point)
	_checkpoints.sort_custom(sort_checkpoints)
	timer.wait_time=max_countdown
	SignalHub.modify_wait_time.connect(on_modify_wait_time)
	SignalHub.reset_time.connect(on_reset_wait_time)


func sort_checkpoints(a:CheckpointPost,b:CheckpointPost)->bool:
	if (a.order_id<b.order_id):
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


func _on_timer_timeout() -> void:
	SignalHub.emit_game_timeout()
