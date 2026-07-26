extends Node2D

@export var is_open: bool = false

@onready var collision_shape: CollisionShape2D = %CollisionShape2D
@onready var sprite: Sprite2D = $Sprite2D
const END_GATE_OPEN:Texture2D = preload("uid://ck1vun6d3lu3u")

func _ready() -> void:
	SignalHub.all_door_generator_destroyed.connect(on_all_door_generator_destroyed)

func interact() -> void:
	if is_open:
		close_door()
	else:
		open_door()

#func _input(_event: InputEvent) -> void:
	#if Input.is_action_just_pressed("1"):
		#interact()

func open_door() -> void:
	is_open = true
	collision_shape.set_deferred("disabled", true)
	sprite.texture=END_GATE_OPEN
	print("Door opened")

func close_door() -> void:
	is_open = false
	collision_shape.set_deferred("disabled", false)
	print("Door closed")


func on_all_door_generator_destroyed()->void:
	interact()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player and is_open:
		SignalHub.emit_game_over(true)
