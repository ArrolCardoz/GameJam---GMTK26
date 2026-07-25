extends Node2D
class_name Item

#set item resource in child init
var _item_resource:ItemResource

@onready var sprite: Sprite2D = $Sprite

func _ready() -> void:
	assert(_item_resource)
	if _item_resource:
		sprite.texture=_item_resource.Sprite

func init() -> void:
	if _item_resource:
		sprite.texture=_item_resource.Sprite
