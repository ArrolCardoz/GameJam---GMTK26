extends Node

const GROUPS:Dictionary[Enums.GroupID,String]={
	Enums.GroupID.Player:"Player",
	Enums.GroupID.PatrolManager:"PatrolManager"
}
#------------------------MiniGame------------------------------------
const TILE_SET_MAPPING: Dictionary = {
	Enums.TILES_TYPES.INVISIBLE_PLACEHOLDER:Vector2i(2, 1),
	Enums.TILES_TYPES.GRASS: Vector2i(0, 0),
	Enums.TILES_TYPES.WALL: Vector2i(1, 0),
	Enums.TILES_TYPES.CORRUPT_WALL: Vector2i(2, 0),
	Enums.TILES_TYPES.CURRENT_SCORE:Vector2i(0,1)
}

const TILE_PROPERTY: Dictionary = {
	Enums.TILES_TYPES.INVISIBLE_PLACEHOLDER:0,
	Enums.TILES_TYPES.GRASS: 3,
	Enums.TILES_TYPES.WALL: 6,
	Enums.TILES_TYPES.CORRUPT_WALL: 0,
	Enums.TILES_TYPES.CURRENT_SCORE:3

}


const PLACE_TILE_COST: Dictionary = {
	Enums.TILES_TYPES.INVISIBLE_PLACEHOLDER:0,
	Enums.TILES_TYPES.GRASS: 0,
	Enums.TILES_TYPES.WALL: 1,
	Enums.TILES_TYPES.CORRUPT_WALL: 1,
	Enums.TILES_TYPES.CURRENT_SCORE:0


}

const REMOVE_TILE_COST: Dictionary = {
	Enums.TILES_TYPES.INVISIBLE_PLACEHOLDER:0,
	Enums.TILES_TYPES.GRASS: 1,
	Enums.TILES_TYPES.WALL: - 1,
	Enums.TILES_TYPES.CORRUPT_WALL: 100,
	Enums.TILES_TYPES.CURRENT_SCORE:0

}

const TILE_SIZE:int=16
