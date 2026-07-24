extends Area2D
class_name UseStationComponent

@export var parent_station:Station


func _on_body_entered(body: Node2D) -> void:
	assert(parent_station,"Station Parent not set")
	if body is Player:
		body.set_nearest_station(parent_station)


func _on_body_exited(body: Node2D) -> void:
	assert(parent_station,"Station Parent not set")
	if body is Player:
		body.remove_nearest_station(parent_station)
