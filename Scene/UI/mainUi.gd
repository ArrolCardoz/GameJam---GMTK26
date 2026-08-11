extends CanvasLayer
class_name MainUI

const MORNING_TIME:float= 720.
const START_LEVEL_TIME:float= 360.
const END_LEVEL_TIME:float=1080.

const REP_UI:PackedScene = preload("uid://bjdg8pmhwh0l6")
const MAX_REP:int=3

@onready var time_label: Label = %Time
@onready var item_display: TextureRect = %ItemDisplay
@onready var item_name: Label = %ItemName
@onready var game_time: Label = %GameTime
@onready var item: VBoxContainer = $MarginContainer/Item
@onready var rep_container: HBoxContainer = %RepContainer
@onready var rep_gain_sfx: AudioStreamPlayerComponent = $REPGainSFX

var _cur_time:float=360.
var _rep_ctr:int


func _ready() -> void:
	SignalHub.reset_time.connect(_on_reset_time)
	SignalHub.pick_item.connect(on_pick_item)
	SignalHub.remove_item.connect(on_remove_item)
	SignalHub.start_game.connect(on_start_game)
	SignalHub.add_rep.connect(on_add_rep)
	SignalHub.remove_rep_UI.connect(on_remove_rep)


func _process(_delta: float) -> void:
	update_UI(_delta)
	if (_cur_time>END_LEVEL_TIME):SignalHub.emit_game_over(false)


func _on_reset_time() -> void:
	pass # Handle UI specific reset visuals if any

func on_pick_item(i:ItemResource)->void:
	item.visible=true
	item_display.texture=i.inventorySprite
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
	var timeOfDaySuffix: String = "PM" if _cur_time > MORNING_TIME else "AM"
	if _hours>12:
		_hours-=12
	var time_string: String = "%02d:%02d %s" % [_hours, int(_min), timeOfDaySuffix]
	return time_string

func on_add_rep()->void:
	if _rep_ctr+1>MAX_REP:return
	rep_gain_sfx.play()
	var rep_instance:RepUI=REP_UI.instantiate()
	_rep_ctr+=1
	rep_container.add_child(rep_instance)

func on_remove_rep()->void:
	if _rep_ctr<1:return
	_rep_ctr-=1
	rep_container.get_child(0).queue_free()
