extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		Globals.speed /= 2
		Globals.running /= 2
		print('ao')

func _on_body_exited(_player):
	Globals.speed *= 2
	Globals.running *= 2
	print('oa')
