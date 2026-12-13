extends Area2D
var inside = false

func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		inside = true


func _on_body_exited(body: Node2D) -> void:
	if body.name == "player":
		inside = false

func _process(float):
	if Globals.Iframes == false and inside == true and Globals.canmove == false:
		Globals.Iframes = true
		Globals.takendamage = true
		print("2")
		Globals.health -= 1
