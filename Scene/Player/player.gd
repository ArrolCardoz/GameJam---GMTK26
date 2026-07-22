extends CharacterBody2D
class_name Player

const BASE_SPEED=200

@export var _speedMultiplyer:float=1.

func _process(_delta: float) -> void:
	var movement_vector:Vector2=get_movement_vector()
	movement_vector.normalized()
	velocity=movement_vector * BASE_SPEED*_speedMultiplyer
	move_and_slide()


func get_movement_vector()->Vector2:
	var x_movement:float=Input.get_axis("move_left","move_right")
	var y_movement:float=Input.get_axis("move_up","move_down")
	return Vector2(x_movement,y_movement)
