extends Area2D

const REFILL_RATE = 5.0 #flame per second
var player = null

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.is_in_group("player"):
		player = body

func _on_body_exited(body):
	if body == player:
		player = null

func _physics_process(delta):
	if player != null:
		player.refill(REFILL_RATE*delta)
