extends StaticBody3D

@export var seat_number = 0
@export var is_good_seat = false
@export var is_taken = false
@export var view_quality = 0.5  # 0 = blocked, 1 = perfect

var player_sitting = false
var original_position = Vector3.ZERO

func _ready():
    original_position = position
    add_to_group("seats")

func interact():
    if not is_taken:
        sit_down()
    else:
        print("Seat is taken!")

func sit_down():
    player_sitting = true
    is_taken = true
    
    # Get player and move them to seat
    var player = get_tree().get_first_node_in_group("player")
    if player:
        player.global_position = global_position + Vector3(0, 0.5, 0)
        
        if is_good_seat:
            print("Perfect seat! You can see the game!")
            # Play goal celebration
            $AudioStreamPlayer3D.play()
            # Win condition - you found a good seat
            GameManager.win_game()
        else:
            print("Bad seat - view is blocked")
            # Trigger frustration animation/sound

func stand_up():
    player_sitting = false

# Check if view is blocked by a tall fan in front
func check_view_blocked():
    var space_state = get_world_3d().direct_space_state
    var query = PhysicsRayQueryParameters3D.create(global_position, global_position + Vector3(0, 1, 5))
    var result = space_state.intersect_ray(query)
    
    if result and result.collider.is_in_group("fan"):
        view_quality = 0.2
        print("View blocked by fan!")
        return true
    else:
        view_quality = 0.8
        return false