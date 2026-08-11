extends Node2D

const DOOR_OPEN_SOUND_CLUE:float=3.60

@export var is_open: bool = false

@onready var collision_shape: CollisionShape2D = %CollisionShape2D
@onready var sprite: Sprite2D = $Sprite2D
@onready var door_open_sfx: AudioStreamPlayer2DComponent = $DoorOpenSFX
@onready var door_open_ambiance: AudioStreamPlayer2DComponent = $DoorOpenAmbiance

const END_GATE_OPEN:Texture2D = preload("uid://ck1vun6d3lu3u")

func _ready() -> void:
	SignalHub.all_door_generator_destroyed.connect(on_all_door_generator_destroyed)

func interact() -> void:
	if is_open:
		close_door()
	else:
		open_door()

func open_door() -> void:
	is_open = true
	door_open_sfx.play_random()
	await get_tree().create_timer(DOOR_OPEN_SOUND_CLUE).timeout
	door_open_ambiance.play_random()
	collision_shape.set_deferred("disabled", true)
	sprite.texture=END_GATE_OPEN

func close_door() -> void:
	is_open = false
	collision_shape.set_deferred("disabled", false)


func on_all_door_generator_destroyed()->void:
	interact()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player and is_open:
		SignalHub.emit_game_over(true)
