extends Node
class_name CalculateScore

@export var remove_block:RemoveBlock
@export var add_block:AddBlock

var _grid: Array[int] = []
var _visited: Array[int] = []
var _width: int = 0
var _height: int = 0

func _ready() -> void:
	assert(remove_block)
	assert(add_block)


func get_current_score(tiles: TileMapLayer) -> int:
	var used_rect:Rect2i = tiles.get_used_rect()
	var rect_pos:Vector2i= used_rect.position
	_width = used_rect.size.x+2
	_height = used_rect.size.y+2
	_grid.resize(_width * _height)
	_visited.resize(_width * _height)
	_grid.fill(7)
	_visited.fill(0)
	for y:int in range(_height):
		for x:int in range(_width):
			set_cell_value(x,y,rect_pos,tiles)
	bfs()
	fill_curr_score_with_tiles(rect_pos,tiles)
	debug_print_grid()
	return _grid.count(0)


func _get_index(x: int, y: int) -> int:
	return x + (y * _width)

func set_cell_value(x: int, y: int,rect_pos:Vector2i,tiles: TileMapLayer) -> void:
		var cur_x:int=x-1+rect_pos.x
		var cur_y:int=y-1+rect_pos.y
		var idx:int=_get_index(x,y)
		var tiledata:TileData= tiles.get_cell_tile_data(Vector2i(cur_x,cur_y))
		if(!tiledata):_grid[idx]=0
		else:
			_grid[idx]=tiledata.get_custom_data("tile_type")
			if _grid[idx]==4:_grid[idx]=0

func debug_print_grid() -> void:
	print("--- Current Grid State ---")
	for y:int in range(_height):
		var row_string: String = ""
		for x:int in range(_width):
			var value:int = _grid[_get_index(x, y)]
			if(value==9):row_string +=". "
			else: row_string += str(value) + " "
		print(row_string)
	print("--------------------------")

func bfs()->void:
	var qx:Array
	var qy:Array
	var dx:Array=[1,-1,0,0]
	var dy:Array=[0,0,1,-1]
	qx.push_back(0)
	qy.push_back(0)
	while(!qx.is_empty()):
		var x:int=qx.front()
		var y:int=qy.front()
		var idx:int = _get_index(x,y)
		_grid[idx]=9
		_visited[_get_index(x,y)]=1
		qx.pop_front()
		qy.pop_front()
		for i:int in range(4):
			var neighbor_x: int = x + dx[i]
			var neighbor_y: int = y + dy[i]
			idx = _get_index(neighbor_x,neighbor_y)
			#print(neighbor_x,' ',neighbor_y,' ',idx)
			if neighbor_x >= 0 and neighbor_x < _width and neighbor_y >= 0 and neighbor_y < _height and idx>=0 and !_visited[idx] and _grid[idx]==0:
				#print("Pass")
				_visited[idx]=1
				qx.push_back(neighbor_x)
				qy.push_back(neighbor_y)

func fill_curr_score_with_tiles(rect_pos:Vector2i,tiles: TileMapLayer)->void:
	for y:int in range(_height):
		for x:int in range(_width):
			var cur_x:int=x-1+rect_pos.x
			var cur_y:int=y-1+rect_pos.y
			var tiledata:TileData=tiles.get_cell_tile_data(Vector2i(cur_x,cur_y))
			var tile_type:int=-1
			var idx:int=_get_index(x,y)
			if(tiledata):
				tile_type=tiledata.get_custom_data("tile_type")
			if _grid[idx] == 0 and tile_type!=4: # Set new progress
				var cell_coords:Vector2i=Vector2i(cur_x,cur_y)
				add_block.place_tile_to_coord(cell_coords,tiles,Enums.TILES_TYPES.CURRENT_SCORE)
			elif _grid[idx]==9 and (tile_type==4 or tile_type==0):#remove progress
				remove_block.remove_tile_from_coods(Vector2i(cur_x,cur_y),tiles,tile_type)
