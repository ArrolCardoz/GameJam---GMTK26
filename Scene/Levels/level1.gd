extends Node2D
class_name Level

@onready var checkpoint_manager: CheckpointManager = $CheckpointManager


	#if(event.is_action_pressed("1")):
		#SignalHub.emit_reset_time()
	#elif(event.is_action_pressed("2")):
		#SignalHub.emit_modify_wait_time(1.1)
	#elif
