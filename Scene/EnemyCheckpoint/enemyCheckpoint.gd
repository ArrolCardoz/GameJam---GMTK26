extends Marker2D
class_name EnemyCheckpoint

@onready var debug_sprite: Sprite2D = $DebugSprite

@export var debug_mod:bool=false
@export var checkpoint_id:int=0
@export var routing_post:bool=false

func _ready() -> void:
	if !debug_mod:debug_sprite.visible=false


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CommonEnemy and routing_post:
		body._get_next_dest()
		body.wait_timer.stop()
