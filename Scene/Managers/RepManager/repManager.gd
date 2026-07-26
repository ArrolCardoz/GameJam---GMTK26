extends Node
class_name RepManager

var _rep:int=5

func _ready() -> void:
	for i:int in range(_rep):
		SignalHub.emit_add_rep()

func _rep_gain()->void:
	_rep+=1;

func _rep_lost()->void:
	_rep-=1
	SignalHub.emit_remove_rep()
	if _rep<1:
		SignalHub.emit_game_over(false)
