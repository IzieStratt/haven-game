extends StaticBody2D

enum kind { pad, surface, wall }

@export var mode = kind.pad
@export var strength = 700.0

var half_size

func _ready():
	var size = $CollisionShape2D.shape.size
	half_size = size / 2

	var shape = RectangleShape2D.new()
	shape.size = size + Vector2(12, 12)
	var collision = CollisionShape2D.new()
	collision.shape = shape
	var area = Area2D.new()
	area.add_child(collision)
	add_child(area)
	area.body_entered.connect(_on_body_entered)

func side_facing(body):
	var offset = body.global_position - global_position
	if abs(offset.x) - half_size.x > abs(offset.y) - half_size.y:
		return Vector2(sign(offset.x), 0)
	if offset.y == 0:
		return Vector2.UP
	return Vector2(0, sign(offset.y))

func _on_body_entered(body):
	if not body.has_method("apply_bounce"):
		return

	var impulse
	if mode == kind.pad:
		var away = (body.global_position - global_position).normalized()
		if away == Vector2.ZERO:
			away = Vector2.UP
		impulse = away * strength
	elif mode == kind.surface:
		impulse = side_facing(body) * strength
	else:
		var dir = -sign(body.velocity.x)
		if dir == 0:
			dir = side_facing(body).x
		if dir == 0:
			dir = -1
		impulse = Vector2(dir * strength, -strength * 0.3)

	if randf() < 0.1:
		impulse.x = -body.facing * max(abs(impulse.x), strength * 0.5)
	body.apply_bounce(impulse)
