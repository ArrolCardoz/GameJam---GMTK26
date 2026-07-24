extends CanvasLayer
class_name MainUI

@onready var time_label: Label = %Time
@onready var item_display: TextureRect = %ItemDisplay
@onready var item_name: Label = %ItemName
@onready var item: VBoxContainer = $MarginContainer/Item

func _ready() -> void:
	SignalHub.reset_time.connect(_on_reset_time)
	SignalHub.pick_item.connect(on_pick_item)
	SignalHub.remove_item.connect(on_remove_item)

func _process(_delta: float) -> void:
	var time_left:float = CheckpointManager._cur_time
	time_label.text = "%.1f" % time_left

func _on_reset_time() -> void:
	pass # Handle UI specific reset visuals if any



func on_pick_item(i:ItemResource)->void:
	print("ITEM PICKED UP")
	item.visible=true
	item_display.texture=i.Sprite
	item_name.text=i.ItemName

func on_remove_item()->void:
	item.visible=false
	item_name.text=""
