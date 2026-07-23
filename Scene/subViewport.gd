extends SubViewport

func _ready() -> void:
	# This tells the subviewport to render the main game map
	world_2d = get_viewport().world_2d
	print(world_2d)
