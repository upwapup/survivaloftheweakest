extends Node2D
@onready var anim = $AnimationPlayer

func _ready():
	Globals.running = 800.0
	Globals.speed = 800.0
	Globals.ween = false
	Globals.picking = false
	Globals.donepicking = false
	Globals.timereset = false
	Globals.canmove = false
	Globals.health = 2
	Globals.maxhealth = 2
	Globals.heartspawns = 5
	Globals.death = false
	Globals.Iframes = false
	Globals.takendamage = false
	Globals.ohio = false
	Globals.Ihealth = false
	Globals.enteredH = false
	Globals.AbeLinc = false
	Globals.BOMB = false
	Globals.zooble = false
	Globals.timecount = 0.001
	Globals.WaveCount = 1
	Globals.archie = false

	Globals.Pillars1 = true
	Globals.Pillars2 = false
	Globals.Pillars3 = false
	Globals.Pillars4 = false
	Globals.Pillars5 = false
	Globals.Pillars6 = false
	Globals.Pillars7= false
	Globals.Pillars8 = false
	Globals.Pillars9 = false
	Globals.Pillars10 = false
	Globals.Pillar1 = true
	Globals.Pillar2 = false
	Globals.Pillar3 = false
	Globals.Pillar4 = false
	Globals.Pillar5 = false
	Globals.Pillar6 = false
	Globals.Pillar7= false
	Globals.Pillar8 = false
	Globals.Pillar9 = false
	Globals.Pillar10 = false
	anim.play("Flicker")
	await get_tree().create_timer(0.33).timeout
	$Flickering.play()
	await get_tree().create_timer(0.67).timeout
	$Flickering.play()
	await get_tree().create_timer(0.83).timeout
	$Flickering.play()
	await get_tree().create_timer(0.67).timeout
	$Flickering.play()
	await get_tree().create_timer(0.5).timeout
	$Flickering.play()
	await $AnimationPlayer.animation_finished
	$Flickering.stop()
	$Intro.play()
	$Sprite2D2.show()
	$Sprite2D3.show()
	$Play.show()
	$Quit.show()
	$Crediting.show()
