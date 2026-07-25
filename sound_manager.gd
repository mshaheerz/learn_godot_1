extends Control

func _ready() -> void:
	play_menu_music()
	
func play_enemy_sound():
	$SoundEnemy.play()
	
func play_sound_coin():
	$SoundCoin.play()

func play_sound_button():
	$SoundButton.play()

func play_sound_fall():
	$SoundFall.play()

func play_menu_music():
	$MusicMenu.play()
func stop_menu_music():
	$MusicMenu.stop()

func play_level_music():
	$MusicLevel.play()
func stop_level_music():
	$MusicLevel.stop()
