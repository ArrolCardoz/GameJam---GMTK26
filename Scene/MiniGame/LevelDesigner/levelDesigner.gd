@tool
extends Node2D

@onready var tiles: TileMapLayer = $TileMapLayer

const LEVELS_PATH:String="res://Resources/MiniGame/LevelText/Level_"

@export var level:int
@export var run_init: bool = false:
	set(value):
		if value:
			initialize_grid()
@export_group("Settings")
@export var override:bool=false


var _grid:String = ""
var _width: int = 0
var _height: int = 0


func initialize_grid() -> void:
	_grid=""
	var used_rect:Rect2i = tiles.get_used_rect()
	var rect_pos:Vector2i= used_rect.position
	_width = used_rect.size.x
	_height = used_rect.size.y
	for y:int in range(_height):
		for x:int in range(_width):
			set_cell_value(x,y,rect_pos)
		_grid+="\n"
	save_file()


func save_file()->void:
	var FILE_PATH:String=LEVELS_PATH+str(level)+".txt"
	if(FileAccess.file_exists(FILE_PATH)&&!override):
		#print("Level Already Exists")
		return
	var writeFile:FileAccess=FileAccess.open(FILE_PATH,FileAccess.WRITE)
	writeFile.store_string(_grid)


func set_cell_value(x: int, y: int,rect_pos:Vector2i) -> void:
		var cur_x:int=x+rect_pos.x
		var cur_y:int=y+rect_pos.y
		var tiledata:TileData= tiles.get_cell_tile_data(Vector2i(cur_x,cur_y))
		if(!tiledata):_grid+="0"
		else: _grid+=str(tiledata.get_custom_data("tile_type"))
