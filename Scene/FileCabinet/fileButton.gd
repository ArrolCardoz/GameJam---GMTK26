extends Button
class_name FileButton

@export var file:File
@onready var open_file_sfx: AudioStreamPlayerComponent = $OpenFileSFX

var _is_open:bool=true

func _ready() -> void:
	SignalHub.close_file.connect(on_close_file)

func _on_pressed() -> void:
	open_file_sfx.play_random()
	visible=false
	_is_open=true
	SignalHub.emit_open_file(file)

func on_close_file()->void:
	visible=true
	_is_open=false
