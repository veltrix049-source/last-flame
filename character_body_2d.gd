extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const GRAVITY = 1000.0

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
	
	if not is_on_floor():
		if velocity.y < 0:
			sprite.play("jump")
		else:
			sprite.play("fall")
	elif dir != 0:
		sprite.play("walk")
	
	else:
		sprite.play("idle")
	

	move_and_slide()
