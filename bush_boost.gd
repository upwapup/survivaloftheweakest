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
		if Input.is_action_just_pressed("Upgradeselect") and is_mouse_over_sprite(my_sprite) and Globals.Pillar1 == true and Globals.picking == true:
			Globals.picking = false
			Globals.Pillar1 = false
			Globals.Pillar2 = true
			Globals.Pillars2 = true
			Globals.donepicking = true
		if Input.is_action_just_pressed("Upgradeselect") and is_mouse_over_sprite(my_sprite) and Globals.Pillar2 == true and Globals.picking == true:
			print("Pillar")
			Globals.picking = false
			Globals.Pillar2 = false
			Globals.Pillar3 = true
			Globals.Pillars3 = true
			Globals.donepicking = true
		if Input.is_action_just_pressed("Upgradeselect") and is_mouse_over_sprite(my_sprite) and Globals.Pillar3 == true and Globals.picking == true:
			Globals.picking = false
			print("Pillar2")
			Globals.Pillar3 = false
			Globals.Pillar4 = true
			Globals.Pillars4 = true
			Globals.donepicking = true
		if Input.is_action_just_pressed("Upgradeselect") and is_mouse_over_sprite(my_sprite) and Globals.Pillar4 == true and Globals.picking == true:
			Globals.picking = false
			Globals.Pillar4 = false
			Globals.Pillar5 = true
			Globals.Pillars5 = true
			Globals.donepicking = true
		if Input.is_action_just_pressed("Upgradeselect") and is_mouse_over_sprite(my_sprite) and Globals.Pillar5 == true and Globals.picking == true:
			Globals.picking = false
			Globals.Pillar5 = false
			Globals.Pillar6 = true
			Globals.Pillars6 = true
			Globals.donepicking = true
		if Input.is_action_just_pressed("Upgradeselect") and is_mouse_over_sprite(my_sprite) and Globals.Pillar6 == true and Globals.picking == true:
			Globals.picking = false
			Globals.Pillar6 = false
			Globals.Pillar7 = true
			Globals.Pillars7 = true
			Globals.donepicking = true
		if Input.is_action_just_pressed("Upgradeselect") and is_mouse_over_sprite(my_sprite) and Globals.Pillar7 == true and Globals.picking == true:
			Globals.picking = false
			Globals.Pillar7 = false
			Globals.Pillar8 = true
			Globals.Pillars8 = true
			Globals.donepicking = true
		if Input.is_action_just_pressed("Upgradeselect") and is_mouse_over_sprite(my_sprite) and Globals.Pillar8 == true and Globals.picking == true:
			Globals.picking = false
			Globals.Pillar8 = false
			Globals.Pillar9 = true
			Globals.Pillars9 = true
			Globals.donepicking = true
		if Input.is_action_just_pressed("Upgradeselect") and is_mouse_over_sprite(my_sprite) and Globals.Pillar9 == true and Globals.picking == true:
			Globals.picking = false
			Globals.Pillar9 = false
			Globals.Pillars10 = true
			Globals.donepicking = true
