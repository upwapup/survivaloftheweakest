extends ColorRect
@onready var anim_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	await get_tree().create_timer(0.2).timeout
	print("EEEEE")
	$ColorRect2.hide()

	anim_player.play("CreditsRoll")
	await anim_player.animation_finished
	get_tree().change_scene_to_file("res://MainMenu.tscn")
