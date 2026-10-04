extends Node2D

signal collected


func _on_area_2d_body_entered(_body: Node2D) -> void:
	collected.emit()
	_pop()


func _pop() -> void:
	var tween := create_tween()
	tween.tween_property(self, "scale", Vector2(2.0, 2.0), 0.15)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.15)
	tween.tween_callback(queue_free)
