extends CanvasLayer

@onready var score_label = $ScoreLabel
@onready var timer_label = $TimerLabel
@onready var message_label = $MessageLabel
@onready var crosshair = $Crosshair

var level_timer = 0
var timer_running = false

func _ready():
    # Hide cursor when UI is active
    visible = true
    update_score_display()
    start_timer()

func _process(delta):
    if timer_running:
        level_timer += delta
        update_timer_display()

func update_score_display():
    if score_label:
        score_label.text = "Score: " + str(GameManager.current_score)

func update_timer_display():
    var seconds = floor(level_timer)
    var milliseconds = floor((level_timer - seconds) * 100)
    if timer_label:
        timer_label.text = "Time: %02d:%02d" % [seconds, milliseconds]

func start_timer():
    timer_running = true
    level_timer = 0

func stop_timer():
    timer_running = false

func show_message(text, duration = 2.0):
    message_label.text = text
    message_label.visible = true
    await get_tree().create_timer(duration).timeout
    message_label.visible = false

func update_health(health_percent):
    # You can implement a health bar here
    pass

func show_interaction_prompt(prompt_text):
    $InteractionPrompt.text = prompt_text
    $InteractionPrompt.visible = true

func hide_interaction_prompt():
    $InteractionPrompt.visible = false