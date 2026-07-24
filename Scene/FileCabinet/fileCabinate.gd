extends Station
class_name FileCabinate


func use()->void:
	SignalHub.emit_open_file_cabinate()
