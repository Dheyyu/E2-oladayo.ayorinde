extends Control

@onready var _button_click_sound := $ButtonClickSound


func _ready() -> void:
	%ScoreLabel.text = str(get_tree().get_meta("score", 0))
	get_tree().remove_meta("score")


func _on_play_again_button_pressed() -> void:
	_button_click_sound.play()
	await _button_click_sound.finished
	get_tree().change_scene_to_file("res://main_menu/main_menu.tscn")
