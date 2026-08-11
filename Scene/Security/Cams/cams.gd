extends Station
class_name Cams

#make cam as child of cams and it will load it in cams
@export var cam_node:Node
@onready var open_cams_sfx: AudioStreamPlayerComponent = $OpenCamsSFX

func use() -> void:
	SignalHub.emit_open_cams()
	var cams_list:Array[Node]=cam_node.get_children()
	var final_list:Array[Camera2D]
	for cam:Node in cams_list:
		if not cam is Cam:
			continue
		final_list.push_back(cam.camera)
		if final_list.size()==4:break
	open_cams_sfx.play_random()
	SignalHub.emit_init_cam(final_list)
