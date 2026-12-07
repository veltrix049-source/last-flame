extends StaticBody2D

var hp = 2.0 #seconds of burning to melt 

func melt(delta):
	hp -= delta
	modulate.a = clamp(hp/2.0,0.2,1.0)
	if hp <= 0.0:
		queue_free()
