extends Control

func _ready():
    # Show mouse cursor in menu
    Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _on_play_button_pressed():
    # Start game at level 1
    GameManager.current_level = 1
    GameManager.current_score = 0
    get_tree().change_scene_to_file("res://levels/Level1.tscn")

func _on_options_button_pressed():
    $Menu.hide()
    $OptionsMenu.show()

func _on_quit_button_pressed():
    GameManager.quit_game()

func _on_back_button_pressed():
    $OptionsMenu.hide()
    $Menu.show()

# For use with Button nodes - connect these in the editor
func on_play():
    _on_play_button_pressed()

func on_quit():
    _on_quit_button_pressed()