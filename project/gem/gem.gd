extends Node2D

signal collected


func _on_area_2d_body_entered(_body: Node2D) -> void:
	collected.emit()
	queue_free()
