extends Control


func _ready() -> void:
	%ScoreLabel.text = str(get_tree().get_meta("score", 0))
	get_tree().remove_meta("score")


func _on_play_again_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu/main_menu.tscn")
