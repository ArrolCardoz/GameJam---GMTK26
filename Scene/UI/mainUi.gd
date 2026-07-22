extends CanvasLayer
class_name MainUI

@onready var time_label: Label = %Time

func _ready() -> void:
	SignalHub.reset_time.connect(_on_reset_time)

func _process(_delta: float) -> void:
	# Polling the manager every frame is extremely cheap and avoids signal clutter
	# for simple UI text updates.
	var time_left = CheckpointManager._cur_time
	time_label.text = "%.1f" % time_left

func _on_reset_time() -> void:
	pass # Handle UI specific reset visuals if any
