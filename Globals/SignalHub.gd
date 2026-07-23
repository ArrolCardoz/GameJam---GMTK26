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

signal open_cams()
func emit_open_cams()->void:
	open_cams.emit()

signal close_cams()
func emit_close_cams()->void:
	close_cams.emit()
#------------------------MiniGame------------------------------------
signal curr_rect_size(size: Rect2i,pos:Vector2i)
func emit_curr_rect_size(size: Rect2i,pos:Vector2i)->void:
	curr_rect_size.emit(size,pos)

signal esc_pressed()
func emit_esc_pressed()->void:
	esc_pressed.emit()
