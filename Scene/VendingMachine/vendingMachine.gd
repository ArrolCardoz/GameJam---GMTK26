extends Station
class_name VendingMachine

const OFFSET:Vector2=Vector2(0.,10.)

var _using:bool=false

@export var energy_drink_scene:PackedScene

@onready var using_vending: Timer = %UsingVending
@onready var can_dropping: Timer = %CanDropping

var _item_collection_node:ItemCollectionNode

func _ready() -> void:
	acquire_item_collection_node()

func use() -> void:
	if _using:
		SignalHub.emit_stop_using_station()
		return
	_using=true
	print("USING VENDING MACHINE")
	using_vending.start()



func acquire_item_collection_node() -> void:
	if not (_item_collection_node):
		_item_collection_node = \
		get_tree().get_first_node_in_group(ItemCollectionNode.GROUP_NAME)

func _on_using_vending_timeout() -> void:
	SignalHub.emit_stop_using_station()
	can_dropping.start()

func _on_can_dropping_timeout() -> void:
	_using=false
	acquire_item_collection_node()
	if not _item_collection_node:return
	var energy_drink_instance:EnergyDrink=energy_drink_scene.instantiate()
	_item_collection_node.add_child(energy_drink_instance)
	energy_drink_instance.position=position+OFFSET
