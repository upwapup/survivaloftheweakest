extends Area2D
func _on_button_pressed() -> void:
	$"Upgradeselect".disabeled = true
@onready var my_sprite = $Sprite2D4
var CD = false
var JC = false
var AC = false
var EC = false
var sam = false

func is_mouse_over_sprite(sprite):
	var mouse_pos = get_global_mouse_position()
	var sprite_rect = Rect2(my_sprite.global_position, my_sprite.texture.get_size() * my_sprite.scale)
	return sprite_rect.has_point(mouse_pos) 

func _process(delta):
	if EC == false:
		EC = true
		$AnimatedSprite2D.hide()
	if Globals.Pillars10 == true:
		$Sprite2D2.show()
		$Sprite2D.hide()
	if Globals.Pillars10 == true and AC == false:
		AC = true
		$AnimatedSprite2D.show()
		$AnimatedSprite2D.play("Spawn")
	if Globals.Pillars10 == true and CD == false and sam == true and Input.is_action_just_pressed("click"):
		Globals.health += 1
		$Sparkle.play()
		CD = true
		$AnimatedSprite2D.play("Despawn")
		await $AnimatedSprite2D.animation_finished
		$AnimatedSprite2D.hide()
		$cdtimer.start()
		print("eek")

func _on_cdtimer_timeout():
	print("TimeFinished")
	CD = false
	JC = true
	$AnimatedSprite2D.show()
	$AnimatedSprite2D.play("Spawn")


func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		sam = true
		print("SSS")


func _on_body_exited(body: Node2D) -> void:
	if body.name == "player":
		sam = false
