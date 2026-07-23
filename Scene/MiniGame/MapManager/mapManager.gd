extends Node
class_name MapManager
static var _maps:Array[TileMapLayer]
static var _maps_in_main:Array[bool]
const GRASS_TILE_SET:Resource = preload("uid://drqrw788upee7")

func _ready() -> void:
	_maps.resize(GameManager.levels.size())
	_maps_in_main.resize(GameManager.levels.size())
	_maps_in_main.fill(false)


func _get_map(level:int)->TileMapLayer:
	if(!_maps[level-1]):initilize_map(level)
	return _maps[level-1]

func _set_map(level:int,map:TileMapLayer)->void:
	if(!_maps[level-1]):
		_maps[level-1]=TileMapLayer.new()
		_maps[level-1].tile_set=GRASS_TILE_SET
	_maps[level-1]=map

func initilize_map(level:int)->void:
	_maps[level-1]=TileMapLayer.new()
	_maps[level-1].tile_set=GRASS_TILE_SET

func set_map_in_main(lvl:int)->void:
	_maps_in_main[lvl-1]=true

func get_map_in_main(lvl:int)->bool:
	return _maps_in_main[lvl-1]
