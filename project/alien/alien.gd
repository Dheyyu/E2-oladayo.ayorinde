extends Area2D


const SPEED := 100.0

var _direction := 1.0
var _float_time := 0.0
var _start_y := 0.0

signal body_hit


func _ready() -> void:
	$AnimatedSprite2D.play("float")
	_start_y = position.y


func _process(delta: float) -> void:
	_float_time += delta
	position.x += SPEED * _direction * delta
	position.y = _start_y + sin(_float_time * 2.0) * 20.0
	if position.x > 1100 or position.x < 50:
		_direction *= -1


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		body_hit.emit()
