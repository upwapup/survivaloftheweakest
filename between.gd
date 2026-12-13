extends Control
@onready var anim_player: AnimationPlayer = $AnimationPlayer
var r8e = false
var ree = false
func _process(_delta):
	$Wave_Count.text = "Wave " + str(Globals.WaveCount)
	if Globals.ween == true:
		r8e = true
		Globals.ween = false
		Globals.canmove = true
		$Darken2.show()
		anim_player.play("Ending")
		Globals.WaveCount += 1
		$ConGRATulation.show()
		await get_tree().create_timer(1.5).timeout
		$Upgrade.play()
		$"../Main Theme".stop()
		ree == true
		await get_tree().create_timer(1).timeout
		$ConGRATulation.hide()
		anim_player.queue("Upgradein")
		Globals.picking = true
	if Globals.donepicking == true:
		print(Globals.health)
		print(Globals.maxhealth)
		print(Globals.heartspawns)
		print(Globals.speed)
		print(Globals.running)
		Globals.donepicking = false
		anim_player.play("Upgradeout")
		await get_tree().create_timer(1).timeout
		anim_player.play("Wavecount")
		$Wave_Count.show()
		await get_tree().create_timer(2.5).timeout
		$Upgrade.stop()
		$"../Main Theme".play()
		Globals.Iframes = true
		$Wave_Count.hide()
		r8e = false
		$Darken2.hide()
		Globals.canmove = false
		Globals.timereset = true
	if Globals.WaveCount == 12:
		Globals.archie = true
