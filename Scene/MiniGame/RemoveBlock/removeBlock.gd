extends Node2D
class_name RemoveBlock

const CURRENT_AREA_SHADER:Shader = preload("uid://ci6ra0tt1npv2")
const ANIMTATION_DURATION:float=0.4
const RESET_SOURCE_ID:int=-1;
const RESET_ALTERNATIVE_TILE:int=-1;
const RESET_ATLAS_COORDS:Vector2i=Vector2i(-1,-1)

@onready var animation_sprites: Node = %AnimationSprites
@onready var remove_tile_sfx: AudioStreamPlayerComponent = $RemoveTileSFX


#return -> Energy consumed
func remove_tile(mouse_pos: Vector2,cur_energy:int,tiles:TileMapLayer) -> int:
	var local_mouse_pos: Vector2i  = tiles.to_local(mouse_pos)
	var mouse_map_coord: Vector2i = tiles.local_to_map(local_mouse_pos)
	var tiledata:TileData=tiles.get_cell_tile_data(mouse_map_coord)
	var tile_property:int=-1
	var tile_type:int=-1
	if(!tiledata):return 0

	tile_property=tiledata.get_custom_data("tile_property")
	tile_type=tiledata.get_custom_data("tile_type")
	if ((tile_property&2)==Enums.TileProperty.REMOVABLE):
		if(-Constants.REMOVE_TILE_COST[tile_type]<=cur_energy):
			tiles.set_cell(
				mouse_map_coord,
				RESET_SOURCE_ID,
				RESET_ATLAS_COORDS,
				RESET_ALTERNATIVE_TILE)
			await remove_tile_from_coods(mouse_map_coord,tiles,tile_type)
			return Constants.REMOVE_TILE_COST[tile_type]
	return 0


func remove_tile_from_coods(cell_coords:Vector2i,tiles:TileMapLayer,tile_type:Enums.TILES_TYPES)->void:
	if(!tiles):return
	var temp_sprite:Sprite2D = Sprite2D.new()
	temp_sprite.texture = tiles.tile_set.get_source(Enums.SourceID.TILES).texture
	temp_sprite.region_enabled = true
	tiles.set_cell(
		cell_coords,
		RESET_SOURCE_ID,
		RESET_ATLAS_COORDS,
		RESET_ALTERNATIVE_TILE)
	if tile_type==Enums.TILES_TYPES.CURRENT_SCORE:
		var shader_mat:ShaderMaterial=ShaderMaterial.new()
		shader_mat.shader=CURRENT_AREA_SHADER
		temp_sprite.material=shader_mat

	var atlas_coords:Rect2 = tiles.tile_set.get_source(Enums.SourceID.TILES)\
		.get_tile_texture_region(Constants.TILE_SET_MAPPING[tile_type])
	temp_sprite.region_rect = atlas_coords

	temp_sprite.global_position = tiles.map_to_local(cell_coords) + tiles.global_position
	animation_sprites.add_child(temp_sprite)

	var tween:Tween = create_tween()
	if tile_type!=Enums.TILES_TYPES.CURRENT_SCORE:
		tween.tween_callback(remove_tile_sfx.play_random)

	tween.tween_property(temp_sprite, "scale", Vector2.ZERO,ANIMTATION_DURATION)\
		.set_ease(Tween.EASE_OUT)\
		.set_trans(Tween.TRANS_BOUNCE)

	tween.tween_callback(func()->void:temp_sprite.queue_free())

	await tween.finished
