extends CharacterBody3D

# Movement settings
@export var walk_speed = 5.0
@export var sprint_speed = 8.0
@export var crouch_speed = 2.5
@export var jump_strength = 4.5

# Mouse settings
@export var mouse_sensitivity = 0.002

# Player state
var current_speed = walk_speed
var is_sprinting = false
var is_crouching = false
var is_hidden = false
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var camera: Camera3D
var original_camera_height = 0.8
var crouch_camera_height = 0.3

func _ready():
    # Find camera
    camera = $Camera3D
    # Add to player group for guards to find
    add_to_group("player")
    # Capture mouse
    Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
    # Mouse look - only when mouse is captured
    if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
        # Horizontal rotation (left/right)
        rotate_y(-event.relative.x * mouse_sensitivity)
        # Vertical rotation (up/down) on camera only
        camera.rotate_x(-event.relative.y * mouse_sensitivity)
        # Clamp vertical look to prevent over-rotation
        camera.rotation.x = clamp(camera.rotation.x, -1.5, 1.5)
    
    # Escape to free mouse (for menus)
    if Input.is_action_just_pressed("pause"):
        if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
            Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
        else:
            Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _physics_process(delta):
    # Handle sprinting
    if Input.is_action_pressed("sprint") and not is_crouching and is_on_floor():
        is_sprinting = true
        current_speed = sprint_speed
    else:
        is_sprinting = false
    
    # Handle crouching
    if Input.is_action_just_pressed("crouch"):
        toggle_crouch()
    
    # Apply crouch speed
    if is_crouching:
        current_speed = crouch_speed
    elif not is_sprinting:
        current_speed = walk_speed
    
    # Get movement input
    var input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
    
    # Apply movement
    velocity.x = direction.x * current_speed
    velocity.z = direction.z * current_speed
    
    # Handle jumping
    if Input.is_action_just_pressed("jump") and is_on_floor() and not is_crouching:
        velocity.y = jump_strength
    
    # Apply gravity
    if not is_on_floor():
        velocity.y -= gravity * delta
    
    move_and_slide()

func toggle_crouch():
    is_crouching = !is_crouching
    if is_crouching:
        camera.position.y = crouch_camera_height
    else:
        camera.position.y = original_camera_height

# Called when hiding in a trash can, etc.
func set_hidden(hidden):
    is_hidden = hidden
    print("Hidden: ", hidden)