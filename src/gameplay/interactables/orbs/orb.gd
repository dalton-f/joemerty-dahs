extends Area2D

enum OrbType {
	PINK,
	YELLOW,
	RED,
	BLUE
}

@export var orb_type: OrbType = OrbType.PINK

var player: CharacterBody2D = null

var jump_buffered := false
var buffer_time := 0.15
var buffer_timer := 0.0

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _process(delta: float) -> void:
	if jump_buffered:
		buffer_timer -= delta

		if buffer_timer <= 0:
			jump_buffered = false

	if player != null and jump_buffered:
		jump_buffered = false
		activate()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("jump") and not event.is_echo():
		jump_buffered = true
		buffer_timer = buffer_time

func activate() -> void:
	match orb_type:
		OrbType.PINK:
			player.jump(0.75)

		OrbType.YELLOW:
			player.jump(1.0)

		OrbType.RED:
			player.jump(1.4)
			
		OrbType.BLUE:
			player.flip_gravity()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = body

func _on_body_exited(body: Node2D) -> void:
	if body == player:
		player = null
