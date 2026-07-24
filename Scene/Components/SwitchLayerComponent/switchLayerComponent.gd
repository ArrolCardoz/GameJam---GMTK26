extends Area2D

@export var layer1:HouseLayer
@export var layer2:HouseLayer
@export var reverseSwitch:bool=false

const MINIMUM_DISTANCE:float = 4.

var enterPoint:Vector2


func _on_body_entered(body: Node2D) -> void:
	if body == get_tree().get_first_node_in_group(Player.GROUP_NAME):
		enterPoint = body.global_position
		_switch_layer()


func _on_body_exited(body: Node2D) -> void:
	if body == get_tree().get_first_node_in_group(Player.GROUP_NAME):
		var leaveOnSamePoint:bool= enterPoint.distance_to(body.global_position)<MINIMUM_DISTANCE

		if leaveOnSamePoint and not reverseSwitch:
			_switch_layer()

func _switch_layer()->void:
	layer1.set_active(not layer1.enabled)
	layer2.set_active(not layer1.enabled)
