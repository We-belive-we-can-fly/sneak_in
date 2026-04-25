extends Node

# Game state
var current_level = 1
var current_score = 0
var has_won = false

# Called when the game starts
func _ready():
    print("GameManager ready! Welcome to Ticketless SneakIn")
    # Lock cursor for first-person controls
    Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

# Restart current level (when caught by guard)
func restart_level():
    print("Restarting level...")
    get_tree().reload_current_scene()

# Go to next level
func next_level():
    current_level += 1
    print("Moving to level: ", current_level)
    
    match current_level:
        2:
            get_tree().change_scene_to_file("res://levels/Level2.tscn")
        3:
            get_tree().change_scene_to_file("res://levels/Level3.tscn")
        _:
            win_game()

# Win the game
func win_game():
    has_won = true
    print("🏆 YOU WON! You snuck into the World Cup! 🏆")
    # Show win screen
    get_tree().change_scene_to_file("res://ui/WinScreen.tscn")

# Add score (for collectibles)
func add_score(points):
    current_score += points
    print("Score: ", current_score)

# Quit game
func quit_game():
    get_tree().quit()