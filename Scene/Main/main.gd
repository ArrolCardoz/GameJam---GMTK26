extends Node
class_name Main

@export var mini_game:PackedScene

@onready var sub_viewport: SubViewport = %SubViewport
@onready var cam: ColorRect = %Cam
@onready var main_level: SubViewportContainer = %MainLevel
@onready var mini_game_node: Node = %MiniGameNode

@onready var cam_viewport: CamViewport = $CanvasLayer/Cam/VBoxContainer/HBoxContainer/CamViewport
@onready var cam_viewport_2: CamViewport = $CanvasLayer/Cam/VBoxContainer/HBoxContainer/CamViewport_2
@onready var cam_viewport_3: CamViewport = $CanvasLayer/Cam/VBoxContainer/HBoxContainer_2/CamViewport_3
@onready var cam_viewport_4: CamViewport = $CanvasLayer/Cam/VBoxContainer/HBoxContainer_2/CamViewport_4
@onready var main_game: CanvasLayer = $CanvasLayer
@onready var filesUI: FileUI = %FilesUI

#temp for gameJam
var cam_viewport_list:Array[CamViewport]


func _ready() -> void:
	sub_viewport.size=get_viewport().get_visible_rect().size
	cam_viewport_list=[cam_viewport,cam_viewport_2,cam_viewport_3,cam_viewport_4]
	SignalHub.open_cams.connect(on_open_cams)
	SignalHub.init_cams.connect(on_init_cams)
	SignalHub.play_mini_game.connect(on_play_mini_game)
	SignalHub.mini_game_complete.connect(on_mini_game_complete)
	SignalHub.open_file_cabinate.connect(on_open_file_cabinate)
	SignalHub.emit_start_game()

	for ports:CamViewport in cam_viewport_list:
		ports.sub_viewport.world_2d=sub_viewport.world_2d



func _unhandled_input(event: InputEvent) -> void:
	if((event.get_action_strength("Esc")||
		event.get_action_strength("Use"))
		and cam.visible):
		get_tree().root.set_input_as_handled()
		#this is to close
		on_open_cams()
	elif((event.get_action_strength("Esc")||
		event.get_action_strength("Use"))
		and filesUI.visible):
		get_tree().root.set_input_as_handled()
		on_close_file_cabinate()
	elif(event.is_action_pressed("Esc")):
		SignalHub.emit_esc_pressed()
		get_tree().root.set_input_as_handled()
	elif(event.is_action_pressed("Esc")):
		SignalHub.emit_esc_pressed()
		get_tree().root.set_input_as_handled()
	elif(event.is_action_pressed("Testing")):
		SignalHub.emit_door_generator_destroyed()
		get_tree().root.set_input_as_handled()

func on_open_cams()->void:
	cam.visible=!cam.visible
	if not cam.visible:
		SignalHub.emit_stop_using_station()


func on_init_cams(cams: Array[Camera2D]) -> void:
	for i:int in range(min(cams.size(), cam_viewport_list.size())):
		cam_viewport_list[i].camera.global_transform = cams[i].global_transform
		cam_viewport_list[i].camera.zoom=cams[i].zoom


func on_play_mini_game(level:MiniGameLevel,player_energy:int,station_ref:Station)->void:
	if not mini_game:
		return
	var mini_game_instance:MiniGameMain=mini_game.instantiate()
	mini_game_node.add_child(mini_game_instance)
	mini_game_instance.set_energy(player_energy)
	mini_game_instance.set_goal(level.goal)
	mini_game_instance.stack_level_component.new_level(level.number,mini_game_instance.map_manager)
	mini_game_instance.update_UI()
	mini_game_instance._station_ref=station_ref
	mini_game_instance._level=level.number
	main_game.visible=false

func on_mini_game_complete(_b:bool)->void:
	main_game.visible=true

func on_open_file_cabinate()->void:
	filesUI.visible=true

func on_close_file_cabinate()->void:
	SignalHub.emit_close_file_cabinate()
	filesUI.visible=false
