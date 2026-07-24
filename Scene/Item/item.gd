extends Node2D
class_name Item

@export var _item_resource:ItemResource

@onready var sprite: Sprite2D = $Sprite

func _ready() -> void:
	if _item_resource:
		sprite.texture=_item_resource.Sprite

func init() -> void:
	if _item_resource:
		sprite.texture=_item_resource.Sprite
