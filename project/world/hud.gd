extends Control

@export var world: Node2D


func _ready() -> void:
	world.score_changed.connect(_update_score)
	world.time_changed.connect(_update_time)
	_update_score()
	_update_time()


func _update_score() -> void:
	%ScoreLabel.text = "Score: %d" % world.score


func _update_time() -> void:
	%TimeLabel.text = "Time: %d" % world.time_remaining
