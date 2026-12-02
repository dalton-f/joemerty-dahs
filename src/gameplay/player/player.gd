class_name Player
extends CharacterBody2D

# Speed value comes from 96 * 10.37 where 96 is the standardised width of each tile in game
# and 10.37 represents how many tiles we expect the player to pass in a second
const SPEED = 995.52

# Gravity and jump velocity have a relationship defined by h = v^2 / 2g
# where h = 2.148 * 96 = 206.208 (just over 2 tiles in pixels) meaning it can be rearranged
# and solved for either velocity or gravity
const GRAVITY = 9000.0
const JUMP_VELOCITY = -1926.19

# 360 degrees in radians
const ROTATION_SPEED = PI * 2.0
# 90 degrees in radians
const ROTATION_STEP = PI / 2.0

@onready var sprite: Sprite2D = $Sprite2D

var gravity_direction = 1

func _physics_process(delta: float) -> void:
	var grounded = is_on_floor() 

	# Add the gravity.
	if not grounded:
		velocity.y += (GRAVITY * gravity_direction) * delta
		
		# Rotate while airborne
		sprite.rotation += (ROTATION_SPEED * gravity_direction) * delta
	else:
		# Snap when landing
		var target_rotation = round(sprite.rotation / ROTATION_STEP) * ROTATION_STEP
		sprite.rotation = lerp_angle(sprite.rotation, target_rotation, 20.0 * delta)

	# Handle jump
	if (Input.is_action_pressed("jump") and grounded):
		jump()
		
	velocity.x = SPEED
	
	move_and_slide()

func jump(multiplier: float = 1.0) -> void:
	velocity.y = JUMP_VELOCITY * multiplier * gravity_direction

func flip_gravity() -> void:
	gravity_direction *= -1
	
	var opposite_gravity = gravity_direction * -1

	up_direction = Vector2(0, opposite_gravity)

	velocity.y = 0
