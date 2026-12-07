extends Area2D

signal pressed
signal released

var count = 0
func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.is_in_group("box"):
		count +=1
		if count ==1:
			pressed.emit()

func _on_body_exited(body):
	if body.is_in_group("box"):
		count -=1
		if count ==0:
			released.emit()
