extends Area2D

enum PadType {
	PINK,
	YELLOW,
	RED,
	BLUE
}

@export var pad_type: PadType = PadType.PINK

var player: CharacterBody2D = null

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func activate() -> void:
	match pad_type:
		PadType.BLUE:
			player.flip_gravity()
		
		PadType.YELLOW:
			player.jump(1.5)
		
		PadType.PINK:
			player.jump(0.8)
		
		PadType.RED:
			player.jump(1.8)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and player == null:
		player = body
		activate()


func _on_body_exited(body: Node2D) -> void:
	if body == player:
		player = null
