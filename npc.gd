extends Area2D
@export var lines: Array[String]=["Flame...,Your life is your light, don't let that burn out.
 Follow the light"]

var player = null
var index = -1

@onready var prompt = $prompt
@onready var box = $DialogueLayer/Panel
@onready var text =$DialogueLayer/Panel/Label

func _ready():
	prompt.hide()
	box.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	$AnimatedSprite2D.play("NPC-purple")
	
func _on_body_entered(body):
	if body.is_in_group("player"):
		player=body
		prompt.show()

func _on_body_exited(body):
	if body == player:
		player = null
		prompt.hide()
		end_dialogue()

func _unhandled_input(event):
	if player != null and event.is_action_pressed("interact"):
		print("E pressed, player = ",player)
		
		advanced()

func advanced():
	index += 1
	print("advanced, index = ",index,"of", lines.size())
	if index >=lines.size():
		end_dialogue()
		return
	prompt.hide()
	box.show()
	text.text = lines[index]
	print("box visible:", box.visible)
	print("panel size:", box.size,"pos:",box.position,"label size", text.size, "text:",text.text)

func end_dialogue():
	index = -1
	box.hide()
	if player != null:
		prompt.show()
		

	
