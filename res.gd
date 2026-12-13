extends Area2D
var silksongactthreeiscool = false
func _on_button_pressed() -> void:
	$"Upgradeselect".disabeled = true
@onready var my_sprite = $Sprite2D2
var e = false


func is_mouse_over_sprite(sprite):
	var mouse_pos = get_global_mouse_position()
	var sprite_rect = Rect2(my_sprite.global_position, my_sprite.texture.get_size() * my_sprite.scale)
	return sprite_rect.has_point(mouse_pos)

func _process(delta):
	if is_mouse_over_sprite(my_sprite):
		silksongactthreeiscool = true
	else:
		silksongactthreeiscool = false
	if e == false:
		e = true
		get_tree().paused = false
		print("iykyk")
		process_mode = Node.PROCESS_MODE_ALWAYS
	if Input.is_action_just_pressed("Upgradeselect") and Globals.AbeLinc == true and silksongactthreeiscool == true:
		print("WWWW")
		get_tree().paused = false
		Globals.AbeLinc = false
		$Sprite2D.hide()
		$Label.hide()
		get_tree().change_scene_to_file("res://MainMenu.tscn")
	if Input.is_action_just_pressed("esc"):
		$Sprite2D.show()
		$Label.show()
		Globals.AbeLinc = true
		get_tree().paused = true
	if Globals.AbeLinc == false:
		$Sprite2D.hide()
		$Label.hide()
