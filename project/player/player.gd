extends CharacterBody2D

const SPEED := 300.0
const JUMP_VELOCITY := -600.0

@onready var _sprite := $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("move_left", "move_right")
	if direction == 0.0:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		_sprite.play("idle")
	else:
		velocity.x = direction * SPEED
		_sprite.play("walk")

	if direction < 0:
		_sprite.flip_h = true
	elif direction > 0:
		_sprite.flip_h = false

	position.x = clamp(position.x, 0, 1152)
	move_and_slide()
