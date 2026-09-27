extends Control

@export var world: Node2D


func _ready() -> void:
	world.score_changed.connect(_update_score)
	world.time_changed.connect(_update_time)
	world.lives_changed.connect(_update_lives)
	_update_score()
	_update_time()
	_update_lives()


func _update_score() -> void:
	%ScoreLabel.text = "Score: %d" % world.score


func _update_time() -> void:
	%TimeLabel.text = "Time: %d" % world.time_remaining


func _update_lives() -> void:
	%LivesLabel.text = "Lives: %d" % world.lives
