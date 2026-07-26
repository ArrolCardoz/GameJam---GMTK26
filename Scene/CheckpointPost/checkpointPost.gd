extends Node2D
class_name CheckpointPost

@onready var marker: Marker2D = %Marker

@export var _order_id:int=0


func _on_collision_shape_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		SignalHub.emit_player_entered_checkpoint(_order_id)
		SignalHub.emit_add_rep()
