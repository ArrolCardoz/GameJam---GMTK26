extends Station
class_name VendingMachine

const OFFSET:Vector2=Vector2(0.,10.)
const SELECTING_POP_SFX_DURATION:float=3.595
const USING_VENDING_MACHINE_SFX:float=2.5 ## can change duration
const POP_DROPPING_SFX_DURATION:float=0.8

var _using:bool=false

@export var energy_drink_scene:PackedScene

@onready var using_vending: Timer = %UsingVending
@onready var can_dropping: Timer = %CanDropping
@onready var using_vending_sfx: AudioStreamPlayer2DComponent = $UsingVendingSFX
@onready var selecting_pop_sfx: AudioStreamPlayer2DComponent = $SelectingPopSFX
@onready var pop_falling_sfx: AudioStreamPlayer2DComponent = $PopFallingSFX

var _item_collection_node:ItemCollectionNode

func _ready() -> void:
	using_vending.wait_time=SELECTING_POP_SFX_DURATION+USING_VENDING_MACHINE_SFX
	can_dropping.wait_time=POP_DROPPING_SFX_DURATION
	acquire_item_collection_node()

func use() -> void:
	if _using:
		SignalHub.emit_stop_using_station()
		return
	_using=true
	using_vending.start()
	selecting_pop_sfx.play()
	await get_tree().create_timer(SELECTING_POP_SFX_DURATION).timeout
	SignalHub.emit_stop_using_station()
	using_vending_sfx.play_random()


func acquire_item_collection_node() -> void:
	if not (_item_collection_node):
		_item_collection_node = \
		get_tree().get_first_node_in_group(ItemCollectionNode.GROUP_NAME)

func _on_using_vending_timeout() -> void:
	using_vending_sfx.stop()
	can_dropping.start()
	pop_falling_sfx.play()

func _on_can_dropping_timeout() -> void:
	_using=false
	acquire_item_collection_node()
	if not _item_collection_node:return
	var energy_drink_instance:EnergyDrink=energy_drink_scene.instantiate()
	_item_collection_node.add_child(energy_drink_instance)
	energy_drink_instance.position=position+OFFSET
