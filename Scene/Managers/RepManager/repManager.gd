extends Node
class_name RepManager

@onready var grace_period: Timer = $GracePeriod

var _rep:int=5

func _ready() -> void:
	for i:int in range(_rep):
		SignalHub.emit_add_rep()

func add_rep()->void:
	_rep+=1;

func remove_rep()->void:
	if not grace_period.is_stopped():
		return
	_rep -= 1
	SignalHub.emit_remove_rep_UI()
	if _rep < 1:
		SignalHub.emit_game_over(false)
	else:
		grace_period.start()
