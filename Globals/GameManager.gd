extends Node
var _level:int=2


const levels:Array[MiniGameLevel]=[
 preload("uid://s8bogpxnlw61"),
 preload("uid://crrba2fbl77d7"),
 preload("uid://wmxknu3it0wh"),
 preload("uid://2inmwt6oj3ai"),
 preload("uid://bplb3phd7fxh3"),
 preload("uid://dl1jcak2oxm74"),
 preload("uid://b2t1qgj8urj5w")
	]
@export var seed_value: int = 12345
@export var threshold: float = 0.2
@export var freq:float=0.8



func set_level(level:int)->void:_level=level

func initilize_level(level:int,tileMap:TileMapLayer)->void:
	#print(tileMap.get_used_rect())
	if(level>levels.size()):return
	_level=level
	var levelTxt:String=levels[_level-1].load_level_from_disk()
	var lines: PackedStringArray = levelTxt.split("\n", false)
	var noise: FastNoiseLite = FastNoiseLite.new()
	noise.seed = randi()
	noise.frequency = freq

	for y:int in range(lines.size()):
		var line:String = lines[y]
		#print(line)
		for x:int in range(line.length()):

			var val:float = noise.get_noise_2d(x, y)
			var currTile:int=int(line[x])
			if(!currTile):
				tileMap.set_cell(Vector2i(x, y), 0)
				continue
			var isCorrupt:bool=Constants.TILE_PROPERTY[currTile]&4
			if val > threshold and isCorrupt:
				var TileCoord:Vector2i=Constants.TILE_SET_MAPPING[currTile+1]
				tileMap.set_cell(Vector2i(x, y), 0, TileCoord)
			else:
				var TileCoord:Vector2i=Constants.TILE_SET_MAPPING[currTile]
				tileMap.set_cell(Vector2i(x, y), 0,TileCoord)
	print(tileMap.get_used_rect(),tileMap.position)
	SignalHub.emit_curr_rect_size(tileMap.get_used_rect(),tileMap.position)
