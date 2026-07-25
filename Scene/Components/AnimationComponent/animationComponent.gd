extends Node
class_name AnimationComponent

@export  var animated_sprite: AnimatedSprite2D
var _facing_direction: String = "Down"

func _ready() -> void:
	assert(animated_sprite)


func update_animation_and_direction(dir: Vector2) -> void:
	if abs(dir.x) > abs(dir.y):
		if dir.x > 0:
			_facing_direction = "Right"
			animated_sprite.play("WalkRight")
		else:
			_facing_direction = "Left"
			animated_sprite.play("WalkLeft")
	else:
		if dir.y > 0:
			_facing_direction = "Down"
			animated_sprite.play("WalkDown")
		else:
			_facing_direction = "Up"
			animated_sprite.play("WalkUp")

func playIdel()->void:
	animated_sprite.play("Idel" + _facing_direction)

func playDrink()->void:
	animated_sprite.play("Drink")
