extends Node

# Audio players
var music_player: AudioStreamPlayer
var sfx_player: AudioStreamPlayer
var ambient_player: AudioStreamPlayer

# Sound effects paths (preload for performance)
var sound_paths = {
    "footstep": "res://sounds/footstep.wav",
    "spotted": "res://sounds/spotted.wav",
    "cheer": "res://sounds/cheer.wav",
    "hide": "res://sounds/hide.wav",
    "gate": "res://sounds/gate.wav",
    "goal": "res://sounds/goal.wav"
}

var sounds = {}

func _ready():
    # Setup audio players
    music_player = AudioStreamPlayer.new()
    sfx_player = AudioStreamPlayer.new()
    ambient_player = AudioStreamPlayer.new()
    
    add_child(music_player)
    add_child(sfx_player)
    add_child(ambient_player)
    
    # Preload sounds
    for sound_name in sound_paths:
        var path = sound_paths[sound_name]
        if ResourceLoader.exists(path):
            sounds[sound_name] = load(path)

func play_sound(sound_name):
    if sounds.has(sound_name):
        sfx_player.stream = sounds[sound_name]
        sfx_player.play()
    else:
        print("Sound not found: ", sound_name)

func play_music(music_stream, loop = true):
    music_player.stream = music_stream
    music_player.play()
    music_player.stream.loop = loop

func stop_music():
    music_player.stop()

func set_music_volume(volume_db):
    music_player.volume_db = volume_db

func set_sfx_volume(volume_db):
    sfx_player.volume_db = volume_db

func play_ambient(ambient_stream):
    ambient_player.stream = ambient_stream
    ambient_player.play()

func stop_all():
    music_player.stop()
    sfx_player.stop()
    ambient_player.stop()