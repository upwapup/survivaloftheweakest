extends Area2D
@onready var anim = $Bomb
var eee = false
var aaa = false

func _ready():
	if Globals.BOMB == true:
		Globals.BOMB = false
		anim.play("Spawn")
		await anim.animation_finished
		anim.play("Detonate")
		await anim.animation_finished
		anim.play("Explode")
		$AnimationPlayer.play("shrink")
		aaa = true
		await get_tree().create_timer(0.3).timeout
		aaa = false
		await anim.animation_finished
		$Bomb.hide()
		queue_free()

func _process(float) -> void:
	if Globals.BOMB == true and Globals.zooble == false:
		Globals.zooble = true
		$Bomb.hide()
	if aaa == true and eee == true and Globals.Iframes == false and Globals.canmove == false:
		print("ew")
		Globals.takendamage = true
		Globals.Iframes = true
		Globals.health -= 1

func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		eee = true
		print("s")


func _on_body_exited(body: Node2D) -> void:
	eee = false
