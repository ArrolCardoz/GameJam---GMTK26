extends CanvasLayer
class_name MainUI

const MORNING_TIME:float= 720.
const START_LEVEL_TIME:float= 360.
const END_LEVEL_TIME:float=1080.

@onready var time_label: Label = %Time
@onready var item_display: TextureRect = %ItemDisplay
@onready var item_name: Label = %ItemName
@onready var game_time: Label = %GameTime
@onready var item: VBoxContainer = $MarginContainer/Item

var _cur_time:float=360.


func _ready() -> void:
	SignalHub.reset_time.connect(_on_reset_time)
	SignalHub.pick_item.connect(on_pick_item)
	SignalHub.remove_item.connect(on_remove_item)
	SignalHub.start_game.connect(on_start_game)


func _process(_delta: float) -> void:
	update_UI(_delta)
	if (_cur_time>END_LEVEL_TIME):SignalHub.emit_game_over(false)


func _on_reset_time() -> void:
	pass # Handle UI specific reset visuals if any

func on_pick_item(i:ItemResource)->void:
	item.visible=true
	item_display.texture=i.Sprite
	item_name.text=i.ItemName

func on_remove_item()->void:
	item.visible=false
	item_name.text=""

func on_start_game()->void:
	_cur_time=START_LEVEL_TIME

func update_UI(_delta:float)->void:
	_cur_time+=_delta
	var time_left:float = CheckpointManager._cur_time
	time_label.text = "%.1f" % time_left
	game_time.text=get_in_game_time()

func get_in_game_time()->String:
	@warning_ignore("integer_division")
	var _hours:int=int(_cur_time)/60
	var _min:int=int(_cur_time)%60
	var timeOfDaySuffix: String = "AM" if _cur_time > MORNING_TIME else "PM"
	if _hours>12:
		_hours-=12
	var time_string: String = "%02d:%02d %s" % [_hours, int(_min), timeOfDaySuffix]
	return time_string
