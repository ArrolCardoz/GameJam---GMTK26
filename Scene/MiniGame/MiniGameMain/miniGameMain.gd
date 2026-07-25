extends Node2D
class_name MiniGameMain

@onready var remove_block_component: RemoveBlock = $RemoveBlockComponent
@onready var add_block_component: AddBlock = $AddBlockComponet
@onready var resource_manager: ResourceManager = $ResourceManager
@onready var score: Label = %Score
@onready var energy: Label = %Energy
@onready var calculate_score: CalculateScore = $CalculateScore
@onready var map_manager: MapManager = $MapManager
@onready var stack_level_component: StackLevelComponent = $StackLevelComponent
@onready var game_camera: Camera2D = $GameCamera

var _goal:int=0

func _ready() -> void:
	stack_level_component.new_level(1,map_manager)
	update_UI()

func load_level(entered_level:int)->void:
	stack_level_component.new_level(entered_level,map_manager)


func _input(event: InputEvent) -> void:
	if(event.is_action_pressed("LeftClick")):
		var mouse_pos:Vector2=get_global_mouse_position()
		resource_manager.spend_energy(
			add_block_component.place_tile(
				mouse_pos,
				Enums.TILES_TYPES.WALL,
				resource_manager.get_energy(),
				map_manager._get_map(GameManager._level))
				)
		update_UI()
	elif(event.is_action_pressed("RightClick")):
		var mouse_pos:Vector2=get_global_mouse_position()
		resource_manager.add_energy(
			remove_block_component.remove_tile(mouse_pos,
			resource_manager.get_energy(),map_manager._get_map(GameManager._level)))
		update_UI()
	elif(event.is_action_pressed("Enter")):
		var result:int=calculate_score.initialize_grid(map_manager._get_map(GameManager._level))
		print(_goal,' ',result)
		SignalHub.emit_mini_game_complete(_goal<=result)
		call_deferred("queue_free")
	elif(event.is_action_pressed("ResetLevel")):
		stack_level_component.new_level(1,map_manager)
	elif(event.is_action_pressed("1")):
		stack_level_component.new_level(1,map_manager)
	elif(event.is_action_pressed("2")):
		stack_level_component.new_level(2,map_manager)
	elif(event.is_action_pressed("3")):
		stack_level_component.new_level(3,map_manager)
	elif(event.is_action_pressed("4")):
		stack_level_component.new_level(4,map_manager)
	elif(event.is_action_pressed("5")):
		stack_level_component.new_level(5,map_manager)
	elif(event.is_action_pressed("6")):
		stack_level_component.new_level(6,map_manager)


func _unhandled_input(event: InputEvent) -> void:
	if(event.is_action_pressed("Esc")):
		get_tree().root.set_input_as_handled()
		SignalHub.emit_pause_pressed()

func update_UI()->void:
	score.text="score:"+str(resource_manager.get_score())
	energy.text="Energy:"+str(resource_manager.get_energy())

func set_goal(n:int)->void:
	_goal=n

func get_goal()->int:
	return _goal
