extends Button
class_name SoundButton
@onready var button_sound: AudioStreamPlayerComponent = $ButtonSound


func _on_pressed() -> void:
	button_sound.play_random()
