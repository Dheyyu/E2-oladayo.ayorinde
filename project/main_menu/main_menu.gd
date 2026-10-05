extends Control

@onready var _button_click_sound := $ButtonClickSound


func _on_play_button_pressed() -> void:
	_button_click_sound.play()
	await _button_click_sound.finished
	get_tree().change_scene_to_file("res://world/world.tscn")
