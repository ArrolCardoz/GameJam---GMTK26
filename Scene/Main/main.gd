extends Node
class_name Main

@onready var sub_viewport: SubViewport = %SubViewport
@onready var cam: ColorRect = %Cam

@onready var cam_viewport: CamViewport = $CanvasLayer/Cam/VBoxContainer/HBoxContainer/CamViewport
@onready var cam_viewport_2: CamViewport = $CanvasLayer/Cam/VBoxContainer/HBoxContainer/CamViewport_2
@onready var cam_viewport_3: CamViewport = $CanvasLayer/Cam/VBoxContainer/HBoxContainer_2/CamViewport_3
@onready var cam_viewport_4: CamViewport = $CanvasLayer/Cam/VBoxContainer/HBoxContainer_2/CamViewport_4



func _ready() -> void:
	SignalHub.open_cams.connect(on_open_cams)
	cam_viewport.sub_viewport.world_2d=sub_viewport.world_2d
	cam_viewport_2.sub_viewport.world_2d=sub_viewport.world_2d
	cam_viewport_3.sub_viewport.world_2d=sub_viewport.world_2d
	cam_viewport_4.sub_viewport.world_2d=sub_viewport.world_2d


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
