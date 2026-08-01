extends Node2D
class_name AddBlock




func place_tile(mouse_pos: Vector2,block_type:Enums.TILES_TYPES,cur_energy:int,tiles:TileMapLayer) -> int:
	var local_mouse_pos: Vector2i  = tiles.to_local(mouse_pos)
	var mouse_map_coord: Vector2i = tiles.local_to_map(local_mouse_pos)
	print(mouse_map_coord)
	var tiledata:TileData=tiles.get_cell_tile_data(mouse_map_coord)
	var tile_property:int=-1
	if(tiledata):
		tile_property=tiledata.get_custom_data("tile_property")
	if ((tile_property&1)==Enums.TileProperty.PLACEABLE||!tiledata):
		if(cur_energy>=Constants.PLACE_TILE_COST[block_type]):
			tiles.set_cell(
				mouse_map_coord,
				Enums.SourceID.TILES,
				Constants.TILE_SET_MAPPING[block_type],
				0)
			return Constants.PLACE_TILE_COST[block_type]
	return 0
