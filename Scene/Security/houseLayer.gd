extends TileMapLayer
class_name HouseLayer
@export var default:bool = false

func _ready() -> void:
	set_active(default)

func set_active(boolean:bool)->void:
	enabled = boolean
	for child: Node in get_children():
		if child is TileMapLayer:
			child.enabled = boolean
