extends Resource
class_name MiniGameLevel

@export var number:int=-1
@export_file("*.txt") var level_file_path: String
@export var corrupt_blocks:int=-1
@export var goal:int=0

func load_level_from_disk() -> String:
	if not FileAccess.file_exists(level_file_path):
		#printerr("File not found: ", level_file_path)
		return ""

	var file:FileAccess = FileAccess.open(level_file_path, FileAccess.READ)
	var content:String = file.get_as_text()
	return content
