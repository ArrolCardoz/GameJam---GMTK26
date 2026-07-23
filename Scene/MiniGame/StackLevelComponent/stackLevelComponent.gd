extends Node
class_name StackLevelComponent
@onready var map_coords_manager: MapCoordsManager = $MapCoordsManager

const GRASS_TILE_SET:Resource = preload("uid://drqrw788upee7")

func new_level(level:int,mapManager:MapManager)->void:
	if(level<0):return
	var map:TileMapLayer=mapManager._get_map(level)
	var cur_pos:Vector2i=map_coords_manager.get_start_coords(level)
	map.position=cur_pos
	GameManager.initilize_level(level,map)
	#check if MapLayer exists in the main scene
	mapManager._set_map(level,map)
	if(mapManager.get_map_in_main(level)):return
	get_parent().get_node("Maps").add_child(map)
	mapManager.set_map_in_main(level)
