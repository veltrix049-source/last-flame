extends CanvasLayer

var rect=ColorRect.new()
var busy=false

func _ready() -> void:
	layer=100
	rect.color=Color.BLACK
	rect.modulate.a=0
	rect.mouse_filter=Control.MOUSE_FILTER_IGNORE
	add_child(rect)
	rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

func change_scene(path:String):
	if busy:
		return
	busy=true
	process_mode=Node.PROCESS_MODE_ALWAYS
	
	var tween=create_tween()
	tween.tween_property(rect,"modulate:a",1.0,0.5)
	await tween.finished
	
	var _err=get_tree().change_scene_to_file(path)
	await get_tree().process_frame
	await get_tree().process_frame
	
	tween=create_tween()
	tween.tween_property(rect,"modulate:a",1.0,0.5)
	await tween.finished
	busy=false
