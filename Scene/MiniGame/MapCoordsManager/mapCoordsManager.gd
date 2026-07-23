extends Node
class_name MapCoordsManager

const LEVEL_BUFFER:Vector2i=Vector2i(4,0)*Constants.TILE_SIZE
const COL_SIZE:int=5

var _row_start:Array[int]=[0]
var _col_start:Array[int]=[0]

func _ready() -> void:
	_row_start.resize(GameManager.levels.size())
	@warning_ignore("integer_division")
	_col_start.resize((GameManager.levels.size()/COL_SIZE)+2)
	_row_start.fill(0)
	_col_start.fill(0)

#returns - start pos of the level
func get_start_coords(level:int)->Vector2i:
	var cur_lvl:int=level-1
	var prev_level:int=cur_lvl-1
	if(prev_level<0):return Vector2i.ZERO+LEVEL_BUFFER
	var prev_map:TileMapLayer = MapManager._maps[prev_level]
	var prev_rect: Rect2i = prev_map.get_used_rect()
	#check if its new row
	@warning_ignore("integer_division")
	if(cur_lvl%COL_SIZE==0):set_start_coords(cur_lvl,Vector2i(0,prev_rect.size.y * Constants.TILE_SIZE)+LEVEL_BUFFER)
	else:

		var prev_map_width_pixels:int = prev_rect.end.x * Constants.TILE_SIZE
		var next_x:int =int( prev_map.position.x) + prev_map_width_pixels + LEVEL_BUFFER.x

		set_start_coords(cur_lvl, Vector2i(next_x, prev_rect.size.y * Constants.TILE_SIZE))
		print("PREV")
		print(prev_rect.end*Constants.TILE_SIZE)
	@warning_ignore("integer_division")
	var result:Vector2i=Vector2i(_row_start[cur_lvl],_col_start[(cur_lvl/COL_SIZE)])
	return result

func set_start_coords(level:int,pos:Vector2i)->void:
	print("TEST")
	print(pos)
	_row_start[level]=pos.x
	@warning_ignore("integer_division")
	_col_start[(level/COL_SIZE)+1]=max(_col_start[level/COL_SIZE],pos.y+LEVEL_BUFFER.x)
