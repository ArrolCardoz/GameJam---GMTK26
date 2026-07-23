extends Node
class_name Main

@onready var sub_viewport: SubViewport = %SubViewport
@onready var cam: ColorRect = %Cam

@onready var cam_viewport: CamViewport = $CanvasLayer/Cam/VBoxContainer/HBoxContainer/CamViewport
@onready var cam_viewport_2: CamViewport = $CanvasLayer/Cam/VBoxContainer/HBoxContainer/CamViewport_2
@onready var cam_viewport_3: CamViewport = $CanvasLayer/Cam/VBoxContainer/HBoxContainer_2/CamViewport_3
@onready var cam_viewport_4: CamViewport = $CanvasLayer/Cam/VBoxContainer/HBoxContainer_2/CamViewport_4

#temp for gameJam
var cam_viewport_list:Array[CamViewport]


func _ready() -> void:
	cam_viewport_list=[cam_viewport,cam_viewport_2,cam_viewport_3,cam_viewport_4]
	SignalHub.open_cams.connect(on_open_cams)
	SignalHub.init_cams.connect(on_init_cams)
	for ports in cam_viewport_list:
		ports.sub_viewport.world_2d=sub_viewport.world_2d



func _unhandled_input(event: InputEvent) -> void:
	if((event.get_action_strength("Esc")||
		event.get_action_strength("Use"))
		and cam.visible):
		get_tree().root.set_input_as_handled()
		on_open_cams()


func on_open_cams()->void:
	print(cam.visible)
	cam.visible=!cam.visible
	if not cam.visible:
		SignalHub.emit_close_cams()


func on_init_cams(cams: Array[Camera2D]) -> void:
	for i in range(min(cams.size(), cam_viewport_list.size())):
		cam_viewport_list[i].camera.global_transform = cams[i].global_transform
		cam_viewport_list[i].camera.zoom=cams[i].zoom
