extends CanvasLayer

@onready var bar = $ProgressBar

func _ready():
	await get_tree().process_frame
	var p = get_tree().get_first_node_in_group("player")
	if p == null:
		print("No player found in group")
		return
	p.flame_changed.connect(func(v):bar.value = v)
	
