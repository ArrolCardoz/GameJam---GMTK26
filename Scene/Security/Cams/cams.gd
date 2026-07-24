extends Station
class_name Cams



func use() -> void:
	SignalHub.emit_open_cams()
	var cams_list:Array[Node]=get_children()
	var final_list:Array[Camera2D]
	for cam:Node in cams_list:
		if not cam is Cam:
			continue
		final_list.push_back(cam.camera)
		if final_list.size()==4:break
	SignalHub.emit_init_cam(final_list)
