extends BasicEnemy
class_name CommonEnemy

const BASE_SPEED:float=100.

var _patrol_manager:PatrolManager
var _speed_multiplyer:float=1.

@onready var navigation_agent: NavigationAgent2D = %NavigationAgent2D
@onready var wait_timer: Timer = %WaitTimer

func _ready() -> void:
	_patrol_manager=get_tree().get_first_node_in_group(Constants.GROUPS[Enums.GroupID.PatrolManager])

func _physics_process(delta: float) -> void:
	print(_current_destination)

	if !navigation_agent.is_target_reached():
		var nav_point_firection=to_local(navigation_agent.get_next_path_position()).normalized()
		velocity=nav_point_firection*BASE_SPEED*_speed_multiplyer*delta
		move_and_slide()
	else: if wait_timer.is_stopped():wait_timer.start()


func _get_next_dest()->void:
	if not is_instance_valid(_patrol_manager):
		_patrol_manager = get_tree().get_first_node_in_group(Constants.GROUPS[Enums.GroupID.PatrolManager])
		if not _patrol_manager:
			return
	_patrol_manager.get_next_enemy_checkpoint(_current_destination.checkpoint_id)
	navigation_agent.target_position=_current_destination.position


func _on_timer_timeout() -> void:
	if position==_current_destination.position:
		_get_next_dest()
	wait_timer.start()
