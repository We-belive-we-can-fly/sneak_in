extends Area3D

@export var hide_effect = true  # Does this hide the player?
@export var is_temporary = false  # One-time use?
@export var detection_reduction = 1.0  # How much it reduces guard detection (0-1)

var player_in_spot = null
var used = false

func _ready():
    body_entered.connect(_on_body_entered)
    body_exited.connect(_on_body_exited)

func _on_body_entered(body):
    if body.is_in_group("player") and (not is_temporary or not used):
        player_in_spot = body
        if hide_effect:
            body.set_hidden(true)
        used = true
        print("Player entered hide spot")
        # Play sound
        $AudioStreamPlayer3D.play()

func _on_body_exited(body):
    if body.is_in_group("player"):
        if hide_effect:
            body.set_hidden(false)
        player_in_spot = null
        print("Player left hide spot")

# Optional: Add a visual indicator when player is hidden
func _process(delta):
    if player_in_spot and hide_effect:
        # Make the spot slightly glow or change color
        modulate = Color(0, 1, 0, 0.5)  # Green tint when hiding
    else:
        modulate = Color(1, 1, 1, 0.5)  # Normal