extends Node
class_name ResourceManager

var _energy:int=5
var _score:int=0

#returns modified energy
func add_energy(n:int)->int:
	_energy+=n
	return _energy

#return - true -> if have enough energy
#       - false -> otherwise
func spend_energy(amount: int) -> bool:
	if _energy >= amount:
		_energy -= amount
		return true
	return false

#returns modified score
func add_score(n:int)->int:
	_score+=n
	return _score

func get_energy()->int:
	return _energy

func get_score()->int:
	return _score

func set_energy(i:int)->void:
	_energy=i
