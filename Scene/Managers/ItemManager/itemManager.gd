extends Node
class_name ItemManager

const ENERGY_DRINK_MOVEMENT_BUFF:float=1.75
const ENERGY_DRINK_INVERSE :float= 1.0 / ENERGY_DRINK_MOVEMENT_BUFF
const ITEM_PACKED_SCENE:PackedScene=preload("uid://bo1phcd6n6ol8")

@onready var energy_drink_timer: Timer = $EnergyDrinkTimer
@onready var timer_collection: Node = $TimerCollection
@onready var soda_open_sfx: AudioStreamPlayerComponent = $SodaOpenSFX

@export var energy_drink_buff_duration:float=10.


var _player:Player
var _item:ItemResource
var _item_collection_node:ItemCollectionNode
#at the moment lets have only 1 inventory spot

func _ready() -> void:
	energy_drink_timer.wait_time=energy_drink_buff_duration
	SignalHub.remove_item.connect(delete_item)
	acquire_player()
	acquire_item_collection_node()

func acquire_player() -> void:
	if not (_player):
		_player = get_tree().get_first_node_in_group(Player.GROUP_NAME)


func acquire_item_collection_node() -> void:
	if not (_item_collection_node):
		_item_collection_node = get_tree().get_first_node_in_group(ItemCollectionNode.GROUP_NAME)


func use()->void:
	if not _item:return
	if _item.ItemID=="Soda":
		delete_item()
		SignalHub.emit_remove_item()
		if _player.animation_component.animated_sprite.animation=="IdelDown":
			_player.animation_component.playDrink()
		_player.modify_movement_multiplyer(ENERGY_DRINK_MOVEMENT_BUFF)
		var drink_timer :Timer= Timer.new()
		drink_timer.wait_time = energy_drink_buff_duration
		drink_timer.one_shot = true
		drink_timer.autostart=true
		soda_open_sfx.play_random()
		add_child(drink_timer)
		drink_timer.timeout.connect(_on_energy_drink_timer_timeout)


func pick_item(pickedItem:Item)->void:
	if not pickedItem:return
	if _item:
		drop_item()
	SignalHub.emit_pick_item(pickedItem._item_resource)
	_item=pickedItem._item_resource
	pickedItem.call_deferred("queue_free")

func delete_item()->void:
	_item=null

func drop_item()->void:
	if not _item:
		return
	var item_instance:Item=ITEM_PACKED_SCENE.instantiate()
	acquire_item_collection_node()
	if not is_instance_valid(_item_collection_node):
		return
	item_instance._item_resource=_item
	_item_collection_node.add_child(item_instance)
	item_instance.init()
	item_instance.position=_player.position
	SignalHub.emit_remove_item()
	_item=null

func _on_energy_drink_timer_timeout() -> void:
	acquire_player()
	if not is_instance_valid(_player):
		return
	_player.modify_movement_multiplyer(ENERGY_DRINK_INVERSE)

func has_soda()->bool:
	if not _item: return false
	return _item.ItemID=="Soda"
