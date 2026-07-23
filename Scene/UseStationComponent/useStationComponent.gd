extends Area2D
class_name UseStationComponent

@onready var parent_node: Node = get_parent()
@export var parent_station:Station


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.set_nearest_station(parent_station)


func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		body.remove_nearest_station(parent_station)
