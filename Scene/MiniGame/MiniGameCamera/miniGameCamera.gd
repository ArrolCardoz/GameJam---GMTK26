extends Camera2D
class_name MiniGameCamera
const PADDING_MULTIPLIER: float = 0.05
const DEFAULT_ZOOM: Vector2 = Vector2(5.63, 5.63)


func _ready() -> void:
	SignalHub.curr_rect_size.connect(move_cam)
	pass


func move_cam(used_rect: Rect2i, pos: Vector2i) -> void:
	if (used_rect.size == Vector2i.ZERO):
		zoom = DEFAULT_ZOOM
		return

	if (used_rect.size.x % 2 == 1 || used_rect.size.y % 2 == 1):
		@warning_ignore("integer_division")
		position = used_rect.get_center() * Constants.TILE_SIZE + \
			Vector2i(Constants.TILE_SIZE / 2, Constants.TILE_SIZE / 2) + pos
	else:
		position = used_rect.get_center() * Constants.TILE_SIZE + pos
	var viewport_size: Rect2i = get_viewport_rect()
	var zoom_x: float = float(viewport_size.size.x) / float(used_rect.size.x * Constants.TILE_SIZE)
	var zoom_y: float = float(viewport_size.size.y) / float(used_rect.size.y * Constants.TILE_SIZE)
	var final_zoom: float = min(zoom_x, zoom_y)
	zoom = Vector2(final_zoom - (final_zoom * PADDING_MULTIPLIER), final_zoom - (final_zoom * PADDING_MULTIPLIER))
