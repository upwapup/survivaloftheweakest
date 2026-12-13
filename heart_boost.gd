extends Area2D
var entered = false
var e = false
func _on_button_pressed() -> void:
	$"Upgradeselect".disabeled = true
@onready var my_sprite = $Sprite2D2


func is_mouse_over_sprite(sprite):
	var mouse_pos = get_global_mouse_position()
	var sprite_rect = Rect2(my_sprite.global_position, my_sprite.texture.get_size() * my_sprite.scale)
	return sprite_rect.has_point(mouse_pos)


func _process(delta):
	if Globals.picking == true:
		if Input.is_action_just_pressed("Upgradeselect") and is_mouse_over_sprite(my_sprite):
			print("health")
			Globals.picking = false
			Globals.Ihealth = true
			Globals.donepicking = true
