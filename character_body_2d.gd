extends CharacterBody2D

const SPEED = 200.0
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
	
	#movement and aanimation code
	var drain = DRAIN_MOVE if dir != 0 else DRAIN_IDLE
	set_flame(flame-drain * delta)
	move_and_slide()
	
	#flicker code
@onready var light = $PointLight2D
var t = 0.0

func _process(delta):
	t +=delta
	light.energy = 1.2 + sin(t * 12.0) * 0.08 + randf_range(-0.05,0.05)

signal flame_changed(value)
#end of flicker code


const MAX_FLAME = 100.0
const DRAIN_IDLE = 1.0 
const DRAIN_MOVE = 2.0
var flame = MAX_FLAME

func _ready():
	add_to_group("player")

@onready var fade = $"../fadelayer/dead_fade_color"
var dead = false

func die():
	if dead:
		return
	dead = true
	set_physics_process(false)
	var tween = create_tween()
	tween.tween_property(fade,"color:a", 1.0,0.5)
	await tween.finished
	get_tree().reload_current_scene()

func set_flame(v):
	flame = clamp(v,0.0, MAX_FLAME)
	flame_changed.emit(flame)
	var f = flame/MAX_FLAME
	light.texture_scale = lerp(0.6,2.0,f)
	light.energy = lerp(0.5,1.3,f)
	if flame <=0.0:
		call_deferred("die")
func refill(amount = MAX_FLAME):
	set_flame(flame + amount)
	
func drain(amount):
	set_flame(flame - amount)
