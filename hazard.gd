extends Area2D

@export var spawn_point = Vector2(300, 300)

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body is CharacterBody2D:
		body.global_position = spawn_point
		body.velocity = Vector2.ZERO
		Global.reset()
