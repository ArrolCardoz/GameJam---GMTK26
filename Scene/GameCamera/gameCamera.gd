extends Camera2D
class_name GameCamera

@export var _lerp_duration: float = 0.15
@export var _look_ahead_distance: float = 50.0
@export var _velocity_smoothing: float = 5.0

var _target_position: Vector2 = Vector2.ZERO
var _player_node: Player = null
var _current_look_offset: Vector2 = Vector2.ZERO

func _process(delta: float) -> void:
	acquire_target(delta)
	global_position = global_position.lerp(_target_position, 1.0 - exp(-delta / _lerp_duration))

func acquire_target(delta: float) -> void:
	if not is_instance_valid(_player_node):
		_player_node = get_tree().get_first_node_in_group(Player.GROUP_NAME)
		if not is_instance_valid(_player_node):
			return
		_current_look_offset = Vector2.ZERO
		return

	var player_pos:Vector2 = _player_node.global_position
	var target_velocity:Vector2 = Vector2.ZERO
	var desired_offset:Vector2 = Vector2.ZERO


	if delta > 0.0:
		target_velocity = _player_node.velocity if "velocity" in _player_node else Vector2.ZERO
	if target_velocity.length_squared() > 100.0:
		desired_offset = target_velocity.normalized() * _look_ahead_distance

	_current_look_offset = _current_look_offset.lerp(desired_offset, 1.0 - exp(-delta * _velocity_smoothing))

	_target_position = player_pos + _current_look_offset
