extends Node2D
class_name Station
@onready var use_station_component: Area2D = $UseStationComponent

func use() -> void:
	assert(false, "Error: use() must be overridden in child class " + name)
