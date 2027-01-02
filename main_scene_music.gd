extends Node2D
@export var min_wait=10.0
@export var max_wait=20.0
@export var chance=0.5

@onready var cave=$cave

func _ready() -> void:
	cave_loop()
func cave_loop():
	while true:
		await get_tree().create_timer(randf_range(min_wait,max_wait,)).timeout
		if randf()<chance and not cave.playing:
			cave.pitch_scale=randf_range(0.9,1.1)
			cave.volume_db=randi_range(-18.0,-8.0)
			cave.play()
