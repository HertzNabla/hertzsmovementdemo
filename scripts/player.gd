extends CharacterBody2D

# this is a note to test push to main
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@onready var textbox = $dialogue as RichTextLabel

func _ready() -> void:
	textbox.append_text("Hey! I'm here!")
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	if not is_on_wall():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_wall():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
