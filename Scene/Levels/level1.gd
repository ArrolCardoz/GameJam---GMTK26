extends Node2D
class_name Level

@onready var ambiancePlayer: AudioStreamPlayerComponent = %AmbianceAudioStreamPlayerComponent


func _ready() -> void:
	ambiancePlayer.play_random()
