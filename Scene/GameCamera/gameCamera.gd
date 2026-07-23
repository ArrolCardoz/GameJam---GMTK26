extends Camera2D
class_name GameCamera

@export var _lerp_duration:float=0.15
var _target_position:Vector2=Vector2.ZERO
var _player_node: Player = null

func _process(delta: float) -> void:
	acquire_target()
	global_position = global_position.lerp(_target_position, 1.0 - exp(-delta / _lerp_duration))

func acquire_target() -> void:
	if not is_instance_valid(_player_node):
		_player_node = get_tree().get_first_node_in_group(Constants.GROUPS[Enums.GroupID.Player])
		if not is_instance_valid(_player_node):
			return
	_target_position=_player_node.global_position
