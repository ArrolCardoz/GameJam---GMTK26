extends Node
class_name RepManager

@onready var grace_period: Timer = $GracePeriod

var _rep:int=1

func _ready() -> void:
	for i:int in range(_rep):
		SignalHub.emit_add_rep()

func _process(_delta: float) -> void:
	print( grace_period.wait_time)

func add_rep()->void:
	_rep+=1;

func remove_rep()->void:
	if not grace_period.is_stopped():
		return
	_rep -= 1
	SignalHub.emit_remove_rep_UI()
	print(_rep, " Rep remaining")
	if _rep < 1:
		SignalHub.emit_game_over(false)
	else:
		grace_period.start()
