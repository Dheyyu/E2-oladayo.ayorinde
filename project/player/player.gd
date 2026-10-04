extends CharacterBody2D

const SPEED := 300.0
const JUMP_VELOCITY := -600.0
const SHAKE_DURATION := 0.5
const SHAKE_STRENGTH := 10.0

var _is_dead := false
var _was_on_floor := false

@onready var _sprite := $AnimatedSprite2D
@onready var _jump_sound := $JumpSound
@onready var _gem_collect_sound := $GemCollectSound
@onready var _death_sound := $DeathSound
@onready var _camera := $Camera2D


func _physics_process(delta: float) -> void:
	if _is_dead:
		return
	_apply_gravity(delta)
	_handle_jump()
	_handle_movement()
	position.x = clamp(position.x, 0, 1152)
	move_and_slide()
	_update_squash_stretch()
	_was_on_floor = is_on_floor()


func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta


func _handle_jump() -> void:
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		_jump_sound.play()
		_sprite.scale = Vector2(0.6, 1.4)


func _handle_movement() -> void:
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


func _update_squash_stretch() -> void:
	if is_on_floor() and not _was_on_floor:
		_sprite.scale = Vector2(1.4, 0.6)
	_sprite.scale = _sprite.scale.lerp(Vector2.ONE, 0.2)


func die(is_final: bool = false) -> void:
	_is_dead = true
	_death_sound.play()
	_sprite.play("dead")
	_shake_camera()
	await get_tree().create_timer(1.0).timeout
	if is_final:
		return
	_respawn()


func _respawn() -> void:
	position = Vector2(150, 270)
	velocity = Vector2.ZERO
	_sprite.scale = Vector2.ONE
	_is_dead = false


func play_gem_collect_sound() -> void:
	_gem_collect_sound.play()


func _shake_camera() -> void:
	var timer := 0.0
	while timer < SHAKE_DURATION:
		var offset := Vector2(
			randf_range(-SHAKE_STRENGTH, SHAKE_STRENGTH),
			randf_range(-SHAKE_STRENGTH, SHAKE_STRENGTH)
		)
		_camera.offset = offset
		await get_tree().process_frame
		timer += get_process_delta_time()
	_camera.offset = Vector2.ZERO
