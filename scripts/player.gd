extends CharacterBody2D

#Physics variables
const SPEED = 500
const GRAVITY = 10
const JUMP_VELOCITY = -500
@export var FATASSWEIGHT = 4 #gravity acceleration

#Type casts: children of CharacterBody2d Node
@onready var textbox = $dialogue as RichTextLabel
@onready var upper_collision_check = $UpperCollisionCheck as Area2D
@onready var hitbox = $PlayerHitbox as CollisionShape2D

func _ready() -> void:
	textbox.append_text("Hey! I'm here!")
	
	
func _physics_process(delta: float) -> void:
	var direction = 0
	var is_crouched = false
	var is_object_above_player = upper_collision_check.get_overlapping_areas()
	var crouched_hitbox_scale_reduction = 0.3
	var is_hitbox_reduced = false
	
	if Input.is_action_pressed("ui_left") == true: #move left
		direction = -1
	elif Input.is_action_pressed("ui_right") == true: #move right
		direction = 1
	else:
		direction = lerp(direction, 0, 0.5) #gradually slow down the player with no input
	if Input.is_action_pressed("ui_down") == true: #check that the player is crouching
		is_crouched = true
		if is_hitbox_reduced == false:
			hitbox.scale.y += crouched_hitbox_scale_reduction
			is_hitbox_reduced = true
		if is_hitbox_reduced == true:
			hitbox.scale.y -= crouched_hitbox_scale_reduction
			is_hitbox_reduced = false
		
	
	velocity.x = direction * SPEED #keep moving
	if is_crouched == true:
		velocity.x = (direction*SPEED)/2
	
	if not is_on_floor():
		velocity.y += GRAVITY 
		if is_crouched == true:
			velocity.y += FATASSWEIGHT * GRAVITY #accelerate gravity if the player is crouching
	if Input.is_action_pressed("ui_accept") == true and is_on_floor(): #long jump
		velocity.y = JUMP_VELOCITY
		if Input.is_action_pressed("ui_down"): #short jump
			velocity.y = JUMP_VELOCITY / 1.05
	

	move_and_slide() #physicsprocess function
