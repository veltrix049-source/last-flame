extends CharacterBody2D

const SPEED = 120.0
const JUMP_VELOCITY = -200.0
const GRAVITY = 900.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var dir = Input.get_axis("ui_left","ui_right")
	velocity.x = dir * SPEED
	
	if dir !=0:
		sprite.flip_h = dir < 0
	
	sprite.play("idle")
	move_and_slide()
