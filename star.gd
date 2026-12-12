extends Area2D

var player=null
@onready var prompt=$Prompt
@onready var star=$Sprite2D

func _ready():
	prompt.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.is_in_group("player"):
		player=body
		prompt.show()

func _on_body_exited(body):
	if body==player:
		player = null
		prompt.hide()

func _unhandled_input(event):
	if player != null and event.is_action_pressed("interact"):
		save()

func save():
	GameState.checkpoint=star.global_position+Vector2(0,-40)
	print("saved at",GameState.checkpoint)
	player.refill()
	var tween= create_tween()
	tween.tween_property(star,"modulate",Color(3,3,3),0.1)
	tween.tween_property(star,"modulate",Color(1,1,1),0.4)
	prompt.text="saved!"
	await get_tree().create_timer(1.0).timeout
	prompt.text="E"
