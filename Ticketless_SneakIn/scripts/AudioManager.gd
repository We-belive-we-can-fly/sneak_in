extends Node

var music_player: AudioStreamPlayer
var sfx_player: AudioStreamPlayer
var ambient_player: AudioStreamPlayer

var sounds = {}

func _ready():
	# Create audio players
	music_player = AudioStreamPlayer.new()
	sfx_player = AudioStreamPlayer.new()
	ambient_player = AudioStreamPlayer.new()

	add_child(music_player)
	add_child(sfx_player)
	add_child(ambient_player)

	# IMPORTANT:
	# Do NOT preload or load any files.
	# We leave sounds empty safely.
	print("AudioManager ready (no sounds loaded)")

func play_sound(sound_name):
	# No errors, just optional debug
	print("SFX requested:", sound_name)

func play_music(music_stream = null, loop = true):
	if music_stream == null:
		print("Music requested but none assigned")
		return

	music_player.stream = music_stream
	music_player.play()
	music_player.stream.loop = loop

func stop_music():
	music_player.stop()

func set_music_volume(volume_db):
	music_player.volume_db = volume_db

func set_sfx_volume(volume_db):
	sfx_player.volume_db = volume_db

func play_ambient(ambient_stream = null):
	if ambient_stream == null:
		print("Ambient requested but none assigned")
		return

	ambient_player.stream = ambient_stream
	ambient_player.play()

func stop_all():
	music_player.stop()
	sfx_player.stop()
	ambient_player.stop()
