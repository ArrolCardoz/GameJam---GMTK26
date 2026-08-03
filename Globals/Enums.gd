extends Node
enum GroupID{
	Player,
	PatrolManager
}

#------------------------MiniGame------------------------------------

#these are bit mask
enum TileProperty {
	PLACEABLE = 1,
	REMOVABLE = 2,
	CAN_CORRUPT=4#add one more to the tile types and you get the corrupt version
}
enum SourceID {
	TILES
}

enum TILES_TYPES {
	INVISIBLE_PLACEHOLDER=0,
	GRASS = 1,
	WALL = 2,
	CORRUPT_WALL=3,
	CURRENT_SCORE=4
}
