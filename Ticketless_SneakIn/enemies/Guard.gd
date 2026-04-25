extends CharacterBody3D

# Patrol settings
@export var patrol_points = []  # Array of Vector3 positions
@export var patrol_speed = 2.0
@export var chase_speed = 4.0

# Detection settings
@export var detection_range = 6.0
@export var detection_angle = 60.0  # Degrees
@export var loses_player_range = 10.0

# Visual elements
@export var vision_color = Color(1, 0, 0, 0.3)

var current_point = 0
var player = null
var is_chasing = false
var last_known_position = Vector3.ZERO
var wait_timer = 0
var is_waiting = false

func _ready():
    # Find player
    player = get_tree().get_first_node_in_group("player")
    # Add debug vision (optional)
    add_vision_debug()

func add_vision_debug():
    # Creates a visible cone for debugging (remove in final game)
    var debug_mesh = MeshInstance3D.new()
    var cylinder = CylinderMesh.new()
    cylinder.top_radius = detection_range
    cylinder.bottom_radius = detection_range
    cylinder.height = 0.1
    debug_mesh.mesh = cylinder
    var debug_material = StandardMaterial3D.new()
    debug_material.albedo_color = vision_color
    debug_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    debug_mesh.material_override = debug_material
    add_child(debug_mesh)

func _physics_process(delta):
    if not player:
        return
    
    var distance_to_player = global_position.distance_to(player.global_position)
    var direction_to_player = (player.global_position - global_position).normalized()
    var is_facing_player = direction_to_player.dot(transform.basis.z) > cos(deg_to_rad(detection_angle))
    
    # Check if player is detected (not hiding and in range)
    if not player.is_hidden and distance_to_player < detection_range and is_facing_player:
        is_chasing = true
        last_known_position = player.global_position
    elif is_chasing and distance_to_player > loses_player_range:
        is_chasing = false
        is_waiting = true
        wait_timer = 2.0  # Wait 2 seconds before resuming patrol
    
    # Handle waiting
    if is_waiting:
        wait_timer -= delta
        if wait_timer <= 0:
            is_waiting = false
    
    # Movement logic
    if is_chasing:
        # Chase player
        var direction = (last_known_position - global_position).normalized()
        velocity.x = direction.x * chase_speed
        velocity.z = direction.z * chase_speed
        move_and_slide()
        
        # Check if caught player
        if distance_to_player < 1.2:
            catch_player()
    elif not is_waiting:
        patrol_movement(delta)

func patrol_movement(delta):
    if patrol_points.is_empty():
        # If no patrol points, just stand still
        velocity.x = 0
        velocity.z = 0
        move_and_slide()
        return
    
    var target = patrol_points[current_point]
    var direction = (target - global_position).normalized()
    velocity.x = direction.x * patrol_speed
    velocity.z = direction.z * patrol_speed
    move_and_slide()
    
    # Look at direction of movement
    if velocity.length() > 0.1:
        look_at(global_position + velocity, Vector3.UP)
    
    # Check if reached patrol point
    if global_position.distance_to(target) < 1.0:
        current_point = (current_point + 1) % patrol_points.size()

func catch_player():
    print("Guard caught the player!")
    GameManager.restart_level()