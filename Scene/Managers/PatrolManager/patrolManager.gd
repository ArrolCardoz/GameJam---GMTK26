extends Node
class_name PatrolManager


@export var patrol_points:Node2D
@export var enemy_node:Node2D


var _checkpoints:Array[EnemyCheckpoint]

func get_next_enemy_checkpoint(id:int)->EnemyCheckpoint:
	if _checkpoints.is_empty():
		return null

	return _checkpoints[(id + 1) % _checkpoints.size()]


func _ready() -> void:
	if !patrol_points:return
	if !enemy_node:return
	for point:EnemyCheckpoint in patrol_points.get_children():
		if !point||not point is EnemyCheckpoint:continue
		_checkpoints.push_back(point)
	_checkpoints.sort_custom(sort_checkpoints)
	var num_enemy:int=enemy_node.get_child_count()
	var i:int=0
	for enemy:BasicEnemy in enemy_node.get_children():
		if !enemy || not enemy is BasicEnemy:continue
		var checkpoint_index:int = int(floor(float(i) / float(num_enemy) * _checkpoints.size()))
		print(checkpoint_index)
		print(_checkpoints[checkpoint_index])
		enemy._current_destination = _checkpoints[checkpoint_index]
		i += 1


func sort_checkpoints(a:EnemyCheckpoint,b:EnemyCheckpoint)->bool:
	if (a.checkpoint_id<b.checkpoint_id):
		return true
	return false
