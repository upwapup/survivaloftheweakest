extends Area2D
func _on_button_pressed() -> void:
	$"Upgradeselect".disabeled = true
@onready var my_sprite = $Sprite2D2


func is_mouse_over_sprite(sprite):
	var mouse_pos = get_global_mouse_position()
	var sprite_rect = Rect2(my_sprite.global_position, my_sprite.texture.get_size() * my_sprite.scale)
	return sprite_rect.has_point(mouse_pos)


func _process(delta):
	if Input.is_action_just_pressed("Upgradeselect") and is_mouse_over_sprite(my_sprite):
		$Fade.show()
		$Fade/fade_timer.start()
		$AnimationPlayer.play("fade_in")
		await $AnimationPlayer.animation_finished
		get_tree().change_scene_to_file("res://Main_Field.tscn")
