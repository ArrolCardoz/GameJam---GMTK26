extends Node2D
class_name Station

@onready var use_station_component: Area2D = $UseStationComponent

@export var _uses_electricity:bool=false
var _usable:bool=true

func use() -> void:
	assert(false, "Error: use() must be overridden in child class " + name)

func disable()->void:
	if _uses_electricity:
		_usable=false

func enable()->void:
	if _uses_electricity:
		_usable=true
