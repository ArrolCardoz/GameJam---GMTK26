extends Node
class_name RepManager

@onready var grace_period: Timer = $GracePeriod
static var MAX_REP:int=3
var _rep:int=3

func _ready() -> void:
	for i:int in range(_rep):
		SignalHub.emit_add_rep_UI()

func add_rep()->void:
	if(_rep+1>MAX_REP):return
	SignalHub.emit_add_rep_UI()
	_rep+=1;

func remove_rep()->void:
	if not grace_period.is_stopped():
		return
	_rep -= 1
	SignalHub.emit_remove_rep_UI()
	print(_rep)
	if _rep < 1:
		SignalHub.emit_game_over(false)
	else:
		grace_period.start()
