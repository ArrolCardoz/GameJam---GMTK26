extends Area2D

var _immunity_tween: Tween

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if _immunity_tween and _immunity_tween.is_valid():
			_immunity_tween.kill()

		body.set_immunity(true)

func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		if _immunity_tween and _immunity_tween.is_valid():
			_immunity_tween.kill()

		_immunity_tween = create_tween()
		_immunity_tween.tween_interval(1.0)
		_immunity_tween.tween_callback(func()->void: body.set_immunity(false))
