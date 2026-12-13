extends CanvasLayer
var ee = false
var eee = false

func _on_mouse_entered():
	eee = true

func _on_mouse_exited():
	eee = false

func _process(_delta):
	if ee == false:
		ee = true
		print("Start works please work")
		visible = false
		get_tree().paused = false
	if Input.is_action_just_pressed("esc"):
		visible = true
		get_tree().paused = true
		print("1")
	if eee == true and Input.is_action_just_pressed("Upgradeselect"):
		print("1")
