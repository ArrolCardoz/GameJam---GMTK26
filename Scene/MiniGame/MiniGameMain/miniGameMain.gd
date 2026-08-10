extends Node2D
class_name MiniGameMain

@onready var add_block_component: AddBlock = $AddBlockComponent
@onready var remove_block_component: RemoveBlock = $RemoveBlockComponent
@onready var resource_manager: ResourceManager = $ResourceManager
@onready var energy: Label = %Energy
@onready var current_score_label: Label = %CurrentScore
@onready var goal: Label = %Goal
@onready var calculate_score: CalculateScore = $CalculateScore
@onready var map_manager: MapManager = $MapManager
@onready var stack_level_component: StackLevelComponent = $StackLevelComponent
@onready var game_camera: Camera2D = $GameCamera

const END_DOOR_LEVEL: int = 7

var _goal: int = 0
var _level: int = 0
var _station_ref: Station
var _did_door_break: bool = false

func _ready() -> void:
	update_UI()

func load_level(entered_level: int) -> void:
	stack_level_component.new_level(entered_level, map_manager)


func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("LeftClick")):
		var mouse_pos: Vector2 = get_global_mouse_position()
		resource_manager.spend_energy(
			await add_block_component.place_tile(
				mouse_pos,
				Enums.TILES_TYPES.GRASS,
				resource_manager.get_energy(),
				map_manager._get_map(GameManager._level))
				)
		update_current_score_lable()
		update_UI()
	elif (event.is_action_pressed("RightClick")):
		var mouse_pos: Vector2 = get_global_mouse_position()
		resource_manager.add_energy(
			await remove_block_component.remove_tile(mouse_pos,
			resource_manager.get_energy(), map_manager._get_map(GameManager._level)))
		update_current_score_lable()
		update_UI()
	elif (event.is_action_pressed("Enter") ):
		end_game()
	elif (event.is_action_pressed("ResetLevel")):
		stack_level_component.new_level(1, map_manager)


func _unhandled_input(event: InputEvent) -> void:
	if (event.is_action_pressed("Esc")):
		get_tree().root.set_input_as_handled()
		SignalHub.emit_pause_pressed()
	elif (event.is_action_pressed("Use")):
		get_tree().root.set_input_as_handled()
		end_game()

func update_UI() -> void:
	update_current_score_lable()
	goal.text = "Goal:" + str(_goal)
	energy.text = "Energy:" + str(resource_manager.get_energy())

func update_current_score_lable() -> void:
	var current_score: int = calculate_score.get_current_score(map_manager._get_map(GameManager._level))
	current_score_label.text = str(current_score)

func set_goal(n: int) -> void:
	_goal = n

func get_goal() -> int:
	return _goal

func set_energy(i: int) -> void:
	resource_manager.set_energy(i)

func end_game()->void:
	var result: int = calculate_score.get_current_score(map_manager._get_map(GameManager._level))
	SignalHub.emit_mini_game_complete(_goal <= result)

	if _level == END_DOOR_LEVEL and not _did_door_break:
		_did_door_break = true
		_station_ref.on_door_generator_destroyed()
	call_deferred("queue_free")
