extends Area2D

@export var drain_rate = 75.0 #flame per second
var player = null

@onready var splash=$AudioStreamPlayer

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(b):
	if b.is_in_group("player"):
		player = b
		splash.play()

func _on_body_exited(b):
	if b == player:
		player = null

func _physics_process(delta):
	if player!= null:
		player.drain(drain_rate * delta)
