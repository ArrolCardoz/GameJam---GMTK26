extends Node2D
class_name Security

@onready var cams: Cams = %Cams

#make cam as child of cams and it will load it in cams
@export var camParentNode:Node

func _ready() -> void:
	cams.cam_node=camParentNode
