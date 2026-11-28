extends CharacterBody2D

const SPEED = 1007.04
const GRAVITY = 9000.0
const JUMP_VELOCITY = -1926.19

const ROTATION_SPEED = PI * 2.0 # 360 degrees per second
const ROTATION_STEP = PI / 2.0  # 90 degrees

@onready var sprite: Sprite2D = $Sprite2D

# h = v^2 / 2g
# h = 2.148 * 96 = 206.208 (just over 2 tiles in pixels)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Handle jump with space or mouse (including holding)
	if (Input.is_action_just_pressed("ui_accept") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)) and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Rotate while airborne
	if not is_on_floor():
		sprite.rotation += ROTATION_SPEED * delta

	# Snap when landing
	else:
		sprite.rotation = round(sprite.rotation / ROTATION_STEP) * ROTATION_STEP

	velocity.x = SPEED
	
	move_and_slide()
