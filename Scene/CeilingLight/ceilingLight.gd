extends Station
class_name  ceilingLight

@onready var point_light: PointLight2D = $PointLight2D

const LIGHT_SWITCH_TRANSISION:float=1.0
const DEFAULT_LIGHT_ENERGY:float=1.75

var _tween:Tween

func use()->void:
	pass

func disable()->void:
	super()
	if not _usable:
		reset_tween()
		_tween.tween_property(point_light,"energy",0.,LIGHT_SWITCH_TRANSISION)


func enable()->void:
	super()
	if _usable:
		reset_tween()
		_tween.tween_property(point_light,"energy",DEFAULT_LIGHT_ENERGY,LIGHT_SWITCH_TRANSISION)

func reset_tween()->void:
	if(_tween&&_tween.is_valid()):
		_tween.kill()
	_tween=create_tween()
