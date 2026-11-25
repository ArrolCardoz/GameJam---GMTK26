extends Node

signal reset_time
func emit_reset_time()->void:
	reset_time.emit()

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

signal stop_using_station()
func emit_stop_using_station()->void:
	stop_using_station.emit()

signal init_cams(A:Array[Camera2D])
func emit_init_cam(A:Array[Camera2D])->void:
	init_cams.emit(A)

signal play_mini_game(level:MiniGameLevel,energy:int)
func emit_play_mini_game(level:MiniGameLevel,energy:int)->void:
	play_mini_game.emit(level,energy)

signal mini_game_complete(result:bool)
func emit_mini_game_complete(result:bool)->void:
	mini_game_complete.emit(result)

signal open_file(file:File)
func emit_open_file(file:File)->void:
	open_file.emit(file)

signal close_file()
func emit_close_file()->void:
	close_file.emit()

signal open_file_cabinate()
func emit_open_file_cabinate()->void:
	open_file_cabinate.emit()

signal close_file_cabinate()
func emit_close_file_cabinate()->void:
	close_file_cabinate.emit()

signal pick_item(i:ItemResource)
func emit_pick_item(i:ItemResource)->void:
	pick_item.emit(i)

signal remove_item()
func emit_remove_item()->void:
	remove_item.emit()

signal start_game()
func emit_start_game()->void:
	start_game.emit()

signal game_over(b:bool)
func emit_game_over(b:bool)->void:
	game_over.emit(b)

signal esc_pressed()
func emit_esc_pressed()->void:
	esc_pressed.emit()

signal add_rep()
func emit_add_rep()->void:
	add_rep.emit()

signal add_rep_UI()
func emit_add_rep_UI()->void:
	add_rep_UI.emit()

signal remove_rep()
func emit_remove_rep()->void:
	remove_rep.emit()

signal remove_rep_UI()
func emit_remove_rep_UI()->void:
	remove_rep_UI.emit()

signal door_generator_destroyed()
func emit_door_generator_destroyed()->void:
	door_generator_destroyed.emit()

signal all_door_generator_destroyed()
func emit_all_door_generator_destroyed()->void:
	all_door_generator_destroyed.emit()

signal update_checkpoint_pointer(new_zone:Vector2)
func emit_update_checkpoint_pointer(new_zone:Vector2)->void:
	update_checkpoint_pointer.emit(new_zone)

signal option_back_pressed()
func emit_option_back_pressed()->void:
	option_back_pressed.emit()
#------------------------MiniGame------------------------------------
signal curr_rect_size(size: Rect2i,pos:Vector2i)
func emit_curr_rect_size(size: Rect2i,pos:Vector2i)->void:
	curr_rect_size.emit(size,pos)

signal pause_pressed()
func emit_pause_pressed()->void:
	pause_pressed.emit()
