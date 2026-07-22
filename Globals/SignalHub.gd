extends Node

signal reset_time
func emit_reset_time()->void:
	reset_time.emit()

signal game_timeout
func emit_game_timeout()->void:
	game_timeout.emit()

signal update_wait_time(time_left: float)
func emit_update_wait_time(time_left: float)->void:
	update_wait_time.emit(time_left)

signal modify_wait_time(time_left: float)
func emit_modify_wait_time(time_left: float)->void:
	modify_wait_time.emit(time_left)

signal player_entered_checkpoint(id:int)
func emit_player_entered_checkpoint(id:int)->void:
	player_entered_checkpoint.emit(id)
