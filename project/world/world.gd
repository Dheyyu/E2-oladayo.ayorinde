extends Node2D


const GEM_SCENE := preload("res://gem/gem.tscn")
const ALIEN_SCENE := preload("res://alien/alien.tscn")
const GAME_DURATION := 45.0
const SPAWN_INTERVAL := 2.0
const LIVES := 3

var score := 0
var time_remaining := GAME_DURATION
var lives := LIVES

signal score_changed
signal time_changed
signal lives_changed


func _ready() -> void:
	_spawn_gem()
	_spawn_alien()
	var timer := Timer.new()
	timer.wait_time = SPAWN_INTERVAL
	timer.autostart = true
	timer.timeout.connect(_spawn_gem)
	add_child(timer)


func _process(delta: float) -> void:
	if time_remaining <= 0:
		return
	time_remaining -= delta
	time_changed.emit()
	if time_remaining <= 0:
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


func _spawn_alien() -> void:
	var spawn_positions: Array[Vector2] = [
		Vector2(400, 200),
		Vector2(700, 150),
		Vector2(900, 250),
	]
	for i in range(2):
		var alien: Node2D = ALIEN_SCENE.instantiate()
		alien.position = spawn_positions[i]
		alien.body_hit.connect(_on_alien_body_hit)
		add_child(alien)


func _on_gem_collected() -> void:
	score += 1
	score_changed.emit()


func _on_alien_body_hit() -> void:
	_lose_life()


func _on_spikes_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		_lose_life()


func _lose_life() -> void:
	lives -= 1
	lives_changed.emit()
	if lives <= 0:
		_end_game()
	else:
		$Player.die()


func _end_game() -> void:
	get_tree().set_meta("score", score)
	get_tree().call_deferred("change_scene_to_file", "res://game_over/game_over.tscn")
