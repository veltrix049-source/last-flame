extends Area2D

@export var zoom_lever=1.005
@export var normal_zoom=1.395
@export var duration=1.0

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.is_in_group("player"):
		_zoom_to(zoom_lever)

func _on_body_exited(body):
	if body.is_in_group("player"):
		_zoom_to(normal_zoom)

func _zoom_to(value):
	var cam=get_viewport().get_camera_2d()
	var tween=create_tween()
	tween.tween_property(cam,"zoom",Vector2(value,value),duration).set_trans(tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
