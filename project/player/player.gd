extends CharacterBody2D

const SPEED := 300.0
const JUMP_VELOCITY := -600.0

var _is_dead := false

@onready var _sprite := $AnimatedSprite2D
@onready var _jump_sound := $JumpSound
@onready var _gem_collect_sound := $GemCollectSound
@onready var _death_sound := $DeathSound


func _physics_process(delta: float) -> void:
	if _is_dead:
		return
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		_jump_sound.play()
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


func die(is_final: bool = false) -> void:
	_is_dead = true
	_death_sound.play()
	_sprite.play("dead")
	await get_tree().create_timer(1.0).timeout
	if is_final:
		return
	position = Vector2(150, 270)
	velocity = Vector2.ZERO
	_is_dead = false


func play_gem_collect_sound() -> void:
	_gem_collect_sound.play()
