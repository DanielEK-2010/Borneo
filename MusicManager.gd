extends Node

var music_player: AudioStreamPlayer

func _ready():
	music_player = AudioStreamPlayer.new()
	add_child(music_player)

func play_song(song: AudioStream):
	# Only restart if it's a DIFFERENT song
	if music_player.stream != song:
		music_player.stream = song
		music_player.play()
	# If it's the same song, do nothing — it just keeps playing!

func stop_music():
	music_player.stop()

func set_volume(volume_db: float):
	music_player.volume_db = volume_db
