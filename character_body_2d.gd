extends CharacterBody2D
@export var spe: float = Globals.speed
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var walk: AudioStreamPlayer = $Walk
var hearts_list : Array[TextureRect]
var heart_list : Array[TextureRect]
var front = true
var back = false
var left = false
var right = false
var northeast = false
var northwest = false
var southeast = false
var southwest = false
var POP = false
var GASP = false
var SHOCK = false
var EESHOCK = false
var ewf = false

func _process(float):
	spe = Globals.speed
	if EESHOCK == false:
		EESHOCK = true
		$ww.hide()
		$qq.hide()
		$zz.hide()
	if Globals.health == 0:
		Globals.death = true
		anim.play("ADEADCHUD")
		Globals.canmove = true
		update_heart_display()
	if Globals.takendamage == true:
		update_heart_display()
		Globals.takendamage = false
	if Globals.ohio == true:
		Globals.ohio = false
		print("heal")
		Globals.health += 1
	if Globals.Ihealth == true:
		Globals.Ihealth = false
		Globals.maxhealth += 1
		update_heart_display()
	if Globals.health > Globals.maxhealth:
		Globals.health = Globals.maxhealth
	update_heart_display()
	if Globals.death == true and POP == false:
		POP = true
		$Fade.show()
		$Fade/fade_timer.start()
		$AnimationPlayer.play("fade_in")
		await $AnimationPlayer.animation_finished
		Globals.maxhealth = 0
		await get_tree().create_timer(1).timeout
		GASP = true
	if GASP == true and SHOCK == false:
		SHOCK = true
		print("AHH QQ ZZ ")
		$ww.show()
		$qq.show()
		$zz.show()
	if GASP == true and Input.is_action_just_pressed("Restart"):
		get_tree().change_scene_to_file("res://MainMenu.tscn")
	if ewf == false and Globals.canmove == false:
		ewf = true
		$bomb.play()
		await get_tree().create_timer(randf_range(0.1, 0.4)).timeout
		ewf = false
	if Globals.archie == true:
		$Fade.show()
		$Fade/fade_timer.start()
		$AnimationPlayer.play("fade_in")
		#await $AnimationPlayer.animation_finished
		#get_tree().change_scene_to_file("res://Credits.tscn")

func _physics_process(_delta: float):
	if Globals.canmove == false:
		var direction: Vector2 = Input.get_vector("Left", "Right", "Up", "Down")
		velocity = direction * spe
		move_and_slide()
	if velocity.y > 0 and velocity.x == 0:
		anim.play("FrontWalk")
		front = true 
		back = false 
		right = false 
		left = false
		northeast = false
		northwest = false
		southeast = false
		southwest = false
	if velocity.y < 0 and velocity.x == 0:
		anim.play("BackWalk")
		front = false 
		back = true 
		right = false 
		left = false
		northeast = false
		northwest = false
		southeast = false
		southwest = false
	if velocity.x < 0 and velocity.y == 0:
		anim.play("LeftWalk")
		front = false 
		back = false 
		right = false 
		left = true
		northeast = false
		northwest = false
		southeast = false
		southwest = false
	if velocity.x > 0 and velocity.y == 0:
		anim.play("SideWalk")
		front = false 
		back = false 
		right = true  
		left = false
		northeast = false
		northwest = false
		southeast = false
		southwest = false
	if velocity.y < 0 and velocity.x < 0:
		anim.play("BackWalk")
		front = false 
		back = true 
		right = false 
		left = false
		northeast = false
		northwest = false
		southeast = false
		southwest = false
	if velocity.y > 0 and velocity.x > 0:
		anim.play("FrontWalk")
		front = true 
		back = false 
		right = false 
		left = false
		northeast = false
		northwest = false
		southeast = false
		southwest = false
	if velocity.y > 0 and velocity.x < 0:
		anim.play("FrontWalk")
		front = true 
		back = false
		right = false 
		left = false
		northeast = false
		northwest = false
		southeast = false
		southwest = false
	if velocity.y < 0 and velocity.x > 0:
		anim.play("BackWalk")
		front = false 
		back = true 
		right = false 
		left = false
		northeast = false
		northwest = false
		southeast = false
		southwest = false
	if velocity == Vector2(0, 0) and front == true:
		anim.play("FrontIdle")
	if velocity == Vector2(0, 0) and back == true:
		anim.play("BackIdle")
	if velocity == Vector2(0, 0) and right == true:
		anim.play("SideIdle")
	if velocity == Vector2(0, 0) and left == true:
		anim.play("LeftIdle")
	if velocity == Vector2(0, 0) and southeast == true:
		anim.play("NorthEastIdle")
	if velocity == Vector2(0, 0) and southwest == true:
		anim.play("NorthWestIdle")
	if velocity == Vector2(0, 0) and northwest == true:
		anim.play("SouthWestIdle")
	if velocity == Vector2(0, 0) and northeast == true:
		anim.play("SouthEastIdle")
func _on_body_entered(_DeathBrick):
	print("e")



func _ready():
	print(Globals.running)
	var hearts_parent = $health_bar/HBoxContainer
	for child in hearts_parent.get_children():
		hearts_list.append(child)
	print(hearts_list)

	var heart_parent = $health_outline/E
	for child in heart_parent.get_children():
		heart_list.append(child)
	print(heart_list)
	#$Fade.show()
	#$Fade/fade_timer.start()
	#$AnimationPlayer.play("fade_out")

func update_heart_display():
	for i in range(hearts_list.size()):
		hearts_list[i].visible = i < Globals.health

	for i in range(heart_list.size()):
		heart_list[i].visible = i < Globals.maxhealth
