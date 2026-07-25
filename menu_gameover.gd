extends Control


func _ready() -> void:
	SoundManager.stop_level_music()
	SoundManager.play_menu_music()


func _on_button_pressed() -> void:
	SoundManager.play_sound_button()
	get_tree().change_scene_to_file("res://menu_title.tscn")
