extends Station
class_name FileCabinate


func use():
	SignalHub.emit_open_file_cabinate()
