extends Node
class_name PatrolManager



signal next_enemy_checkpoint(id:int)
func get_next_enemy_checkpoint(id:int)->void:
	next_enemy_checkpoint.emit(id)
