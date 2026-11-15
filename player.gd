extends CharacterBody2D

const speed = 300.0
const jump_velocity = -450.0
const ground_accel = 2000.0
const air_accel = 700.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var bounce_time = 0.0
var facing = 1.0

func _ready():
	Global.start_time = Time.get_ticks_msec()
	Global.bumps = 0
	Global.won = false

func apply_bounce(impulse):
	var n = impulse.normalized()
	velocity = velocity - n * velocity.dot(n) + impulse
	bounce_time = 0.2
	Global.bumps += 1

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	if bounce_time > 0:
		bounce_time -= delta
	else:
		var direction = Input.get_axis("move_left", "move_right")
		if direction != 0:
			facing = sign(direction)
		var target = direction * speed
		if is_on_floor():
			velocity.x = move_toward(velocity.x, target, ground_accel * delta)
		elif direction != 0 and (sign(velocity.x) != direction or abs(velocity.x) < speed):
			velocity.x = move_toward(velocity.x, target, air_accel * delta)

	move_and_slide()
