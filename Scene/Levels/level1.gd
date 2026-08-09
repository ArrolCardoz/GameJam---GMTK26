extends Node2D
class_name Level

@onready var _ambiancePlayer: AudioStreamPlayerComponent = %AmbianceAudioStreamPlayerComponent


func _ready() -> void:
	_ambiancePlayer.play_random()
