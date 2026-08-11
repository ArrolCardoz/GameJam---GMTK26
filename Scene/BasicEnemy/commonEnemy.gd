extends BasicEnemy
class_name CommonEnemy

const BASE_SPEED:float=100.

var _patrol_manager:PatrolManager
var _speed_multiplyer:float=1.
var _inspect_step: int = 0

@onready var navigation_agent: NavigationAgent2D = %NavigationAgent2D
@onready var wait_timer: Timer = %WaitTimer
@onready var animation_component: AnimationComponent = $AnimationComponent
@onready var detect_enemy_component: DetectEnemyComponent = %DetectEnemyComponent
@onready var walking_sfx: AudioStreamPlayer2DComponent = $WalkingSFX

func _ready() -> void:
	_patrol_manager=get_tree().get_first_node_in_group(Constants.GROUPS[Enums.GroupID.PatrolManager])
	if _current_destination:
		navigation_agent.target_position = _current_destination.global_position


func _physics_process(_delta: float) -> void:
	if not _current_destination:
		return
	if !navigation_agent.is_target_reached():
		var next_path_pos:Vector2 = navigation_agent.get_next_path_position()
		var nav_point_direction:Vector2 = global_position.direction_to(next_path_pos)
		velocity=nav_point_direction*BASE_SPEED*_speed_multiplyer
		animation_component.update_animation_and_direction(nav_point_direction)
		if not walking_sfx.playing:
			walking_sfx.play()

		move_and_slide()
		if velocity.length_squared() > 0.0:
			detect_enemy_component.look_at(global_position + velocity)
	else:
		if wait_timer.is_stopped():
			_inspect_step=0
			animation_component.playIdel()
			wait_timer.start()
			if walking_sfx.playing:
				walking_sfx.stop()


func _get_next_dest()->void:
	if not is_instance_valid(_patrol_manager):
		_patrol_manager = get_tree().get_first_node_in_group(Constants.GROUPS[Enums.GroupID.PatrolManager])
		if not _patrol_manager:
			return
	_current_destination = _patrol_manager.get_next_enemy_checkpoint(_current_destination.checkpoint_id)

	if _current_destination:
		navigation_agent.target_position = _current_destination.global_position

func investigate(location:Vector2)->void:
	stop_inspecting()
	navigation_agent.target_position = location


func stop_inspecting() -> void:
	wait_timer.stop()
	_inspect_step = 0
	detect_enemy_component.rotation = 0.0


func _on_timer_timeout() -> void:
	match _inspect_step:
		0:
			detect_enemy_component.rotation = deg_to_rad(-60.0)
			_inspect_step += 1
			wait_timer.start()
		1:
			detect_enemy_component.rotation = deg_to_rad(60.0)
			_inspect_step += 1
			wait_timer.start()
		_:
			detect_enemy_component.rotation = 0.0
			_inspect_step = 0
			_get_next_dest()
