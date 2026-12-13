extends Control

func _on_mouse_entered():
	Globals.enteredH = true
	print("w")
	
func _on_mouse_exited():
	Globals.enteredH = false
