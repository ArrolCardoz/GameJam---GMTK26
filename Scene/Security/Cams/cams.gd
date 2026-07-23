extends Station
class_name Cams

func use() -> void:
	SignalHub.emit_open_cams()
