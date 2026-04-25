extends StaticBody3D

@export var requires_ticket = true
@export var is_open = false
@export var open_speed = 2.0

var target_rotation = 0
var player_nearby = false

func _ready():
    # Add detection area
    var detection_area = Area3D.new()
    detection_area.add_child(CollisionShape3D.new())
    detection_area.shape = BoxShape3D.new()
    detection_area.scale = Vector3(3, 2, 2)
    detection_area.body_entered.connect(_on_player_entered)
    detection_area.body_exited.connect(_on_player_exited)
    add_child(detection_area)
    
    target_rotation = rotation.y

func _process(delta):
    # Smooth rotation for opening/closing
    rotation.y = lerp(rotation.y, target_rotation, delta * open_speed)

func interact():
    if requires_ticket:
        # Check if player has ticket (score based)
        if GameManager.current_score >= 10:
            open_gate()
        else:
            print("Need a ticket! Find one first.")
            $AudioStreamPlayer3D.play()  # Error sound
    else:
        open_gate()

func open_gate():
    is_open = true
    target_rotation = 1.57  # 90 degrees
    print("Gate opened!")
    $AudioStreamPlayer3D.play()  # Gate sound

func close_gate():
    is_open = false
    target_rotation = 0

func _on_player_entered(body):
    if body.is_in_group("player"):
        player_nearby = true
        # Show interaction prompt (will need UI)

func _on_player_exited(body):
    if body.is_in_group("player"):
        player_nearby = false