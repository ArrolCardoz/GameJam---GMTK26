extends Node
class_name Main

@onready var checkpoint_manager: CheckpointManager = $CheckpointManager


func _input(event: InputEvent) -> void:
	if(event.is_action_pressed("1")):
		SignalHub.emit_reset_time()
	elif(event.is_action_pressed("2")):
		SignalHub.emit_modify_wait_time(1.1)
