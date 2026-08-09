extends AudioStreamPlayer2D
class_name AudioStreamPlayer2DComponent

@export var streams:Array[AudioStream]
@export var min_pitch:float=1.
@export var max_pitch:float=1.

func play_random()->void:
	if streams.size()<=0 and not playing:return
	pitch_scale=randf_range(min_pitch,max_pitch)
	stream=streams.pick_random()
	play()
