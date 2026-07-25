extends Area2D
class_name DetectEnemyComponent

@export var parent_item:CommonEnemy

func _on_body_entered(body: Node2D) -> void:
	assert(parent_item,"Item Parent not set")
	if body is Player:
		body.set_nearest_item(parent_item)


func _on_body_exited(body: Node2D) -> void:
	assert(parent_item,"Item Parent not set")
	if body is Player:
		body.remove_nearest_item(parent_item)
