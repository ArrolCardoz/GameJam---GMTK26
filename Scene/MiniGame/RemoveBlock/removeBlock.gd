extends Node2D
class_name RemoveBlock

const RESET_SOURCE_ID:int=-1;
const RESET_ALTERNATIVE_TILE:int=-1;
const RESET_ATLAS_COORDS:Vector2i=Vector2i(-1,-1)

#return -> Energy consumed
func remove_tile(mouse_pos: Vector2,cur_energy:int,tiles:TileMapLayer) -> int:
	var local_mouse_pos: Vector2i  = tiles.to_local(mouse_pos)
	var mouse_map_coord: Vector2i = tiles.local_to_map(local_mouse_pos)
	var tiledata:TileData=tiles.get_cell_tile_data(mouse_map_coord)
	var tile_property:int=-1
	if(!tiledata):return 0

	tile_property=tiledata.get_custom_data("tile_property")
	if ((tile_property&2)==Enums.TileProperty.REMOVABLE):
		if(-Constants.REMOVE_TILE_COST[tiledata.get_custom_data("tile_type")]<=cur_energy):
			tiles.set_cell(
				mouse_map_coord,
				RESET_SOURCE_ID,
				RESET_ATLAS_COORDS,
				RESET_ALTERNATIVE_TILE)
			return Constants.REMOVE_TILE_COST[tiledata.get_custom_data("tile_type")]
	return 0

func remove_score_tile_from_coods(tile_coord: Vector2i,tiles:TileMapLayer) -> void:
	if(!tiles):return
	tiles.set_cell(
		tile_coord,
		RESET_SOURCE_ID,
		RESET_ATLAS_COORDS,
		RESET_ALTERNATIVE_TILE)
