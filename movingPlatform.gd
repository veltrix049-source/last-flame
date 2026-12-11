extends AnimatableBody2D

@export var distance := Vector2(0,-600)
@export var duration :=3.0

func _ready():
	var start := position
	var tween :=create_tween().set_loops()
	tween.tween_property(self,"position",start+distance,duration)
	tween.tween_property(self,"position",start,duration)
