extends Node2D
class_name AddBlock

const CURRENT_AREA_SHADER:Shader = preload("uid://ci6ra0tt1npv2")
const ANIMTATION_DURATION:float=0.25

@onready var animation_sprites: Node = %AnimationSprites
@onready var audio_stream_player_component: AudioStreamPlayerComponent = $AudioStreamPlayerComponent

func place_tile(mouse_pos: Vector2,tile_type:Enums.TILES_TYPES,cur_energy:int,tiles:TileMapLayer) -> int:
	var local_mouse_pos: Vector2i  = tiles.to_local(mouse_pos)
	var mouse_map_coord: Vector2i = tiles.local_to_map(local_mouse_pos)
	print(mouse_map_coord)
	var tiledata:TileData=tiles.get_cell_tile_data(mouse_map_coord)
	var tile_property:int=-1
	if(tiledata):
		tile_property=tiledata.get_custom_data("tile_property")
	if ((tile_property&1)==Enums.TileProperty.PLACEABLE||!tiledata):
		if(cur_energy>=Constants.PLACE_TILE_COST[tile_type]):
			await place_tile_to_coord(mouse_map_coord,tiles,tile_type)
			return Constants.PLACE_TILE_COST[tile_type]
	return 0

func place_tile_to_coord(cell_coords:Vector2i,tiles:TileMapLayer,tile_type:Enums.TILES_TYPES)->void:
	if(!tiles):return
	if(tile_type==2):
		pass
	tiles.set_cell(cell_coords, Enums.SourceID.TILES, Constants.TILE_SET_MAPPING[tile_type])
	var temp_sprite:Sprite2D = Sprite2D.new()
	temp_sprite.texture = tiles.tile_set.get_source(Enums.SourceID.TILES).texture
	temp_sprite.region_enabled = true
	if tile_type==Enums.TILES_TYPES.CURRENT_SCORE:
		var shader_mat:ShaderMaterial=ShaderMaterial.new()
		shader_mat.shader=CURRENT_AREA_SHADER
		temp_sprite.material=shader_mat

	var atlas_coords:Rect2 = tiles.tile_set.get_source(Enums.SourceID.TILES)\
		.get_tile_texture_region(Constants.TILE_SET_MAPPING[tile_type])
	temp_sprite.region_rect = atlas_coords
	temp_sprite.global_position = tiles.map_to_local(cell_coords) + tiles.global_position
	temp_sprite.scale = Vector2.ZERO
	animation_sprites.add_child(temp_sprite)

	var tween:Tween = create_tween()
	tween.parallel()
	tween.tween_callback(audio_stream_player_component.play_random)
	tween.tween_property(temp_sprite, "scale", Vector2.ONE,ANIMTATION_DURATION)\
		.set_ease(Tween.EASE_OUT)\
		.set_trans(Tween.TRANS_BOUNCE)
	tween.tween_callback(func()->void:
		temp_sprite.queue_free()
	)
	await tween.finished
