extends Marker2D
class_name EnemyCheckpoint

@onready var debug_sprite: Sprite2D = $DebugSprite

@export var debug_mod:bool=false
@export var checkpoint_id:int=0

func _ready() -> void:
	if !debug_mod:debug_sprite.visible=false
