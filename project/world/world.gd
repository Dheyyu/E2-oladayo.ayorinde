extends Node2D

const GEM_SCENE := preload("res://gem/gem.tscn")
const GAME_DURATION := 45.0
const SPAWN_INTERVAL := 2.0

var score := 0
var time_remaining := GAME_DURATION

signal score_changed
signal time_changed


func _ready() -> void:
	_spawn_gem()
	var timer := Timer.new()
	timer.wait_time = SPAWN_INTERVAL
	timer.autostart = true
	timer.timeout.connect(_spawn_gem)
	add_child(timer)


func _process(delta: float) -> void:
	time_remaining -= delta
	time_changed.emit()
	if time_remaining <= 0:
		_end_game()
	if $Player.position.y > 800:
		_end_game()


func _spawn_gem() -> void:
	var spawn_positions: Array[Vector2] = [
		Vector2(150, 270),
		Vector2(300, 270),
		Vector2(512, 160),
		Vector2(650, 160),
		Vector2(950, 215),
		Vector2(1050, 160),
		Vector2(200, 150),
	]
	var gem: Node2D = GEM_SCENE.instantiate()
	gem.position = spawn_positions[randi() % spawn_positions.size()]
	gem.collected.connect(_on_gem_collected)
	add_child(gem)


func _on_gem_collected() -> void:
	score += 1
	score_changed.emit()


func _end_game() -> void:
	get_tree().set_meta("score", score)
	get_tree().change_scene_to_file("res://game_over/game_over.tscn")


func _on_spikes_body_entered(body: Node2D) -> void:
	_end_game()

func _on_spikes_2_body_entered(body: Node2D) -> void:
	_end_game()
