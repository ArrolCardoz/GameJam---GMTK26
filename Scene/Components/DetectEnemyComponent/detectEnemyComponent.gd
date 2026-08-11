extends Area2D
class_name DetectEnemyComponent

@onready var caught_sfx: AudioStreamPlayer2DComponent = $Caught_SFX
@export var parent_item:CommonEnemy
var _player_in_range:bool=false
var _player:Player
func _ready() -> void:
	assert(parent_item)
	acquire_player()



func _physics_process(_delta: float) -> void:
	if _player_in_range:
		acquire_player()
		if has_line_of_sight()and not _player._is_rep_immunity:
			SignalHub.emit_remove_rep()
			if not caught_sfx.playing :
				caught_sfx.play_random()
				#this is bad i would rewrite this because right not grace period is
				#not connected through rep manager so i just made sfx duration to match it

func _on_body_entered(_body: Node2D) -> void:
	_player_in_range=true


func _on_body_exited(_body: Node2D) -> void:
	_player_in_range=false

func has_line_of_sight() -> bool:
	var space_state: PhysicsDirectSpaceState2D= get_world_2d().direct_space_state
	var query :PhysicsRayQueryParameters2D= \
	PhysicsRayQueryParameters2D.create(global_position, _player.global_position)
	query.exclude = [self, get_parent()]
	var result:Dictionary = space_state.intersect_ray(query)
	if result and result.collider is Player:
		return true
	return false


func acquire_player() -> void:
	if not (_player):
		_player = get_tree().get_first_node_in_group(Player.GROUP_NAME)
