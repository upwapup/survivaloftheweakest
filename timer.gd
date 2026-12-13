extends Control

@onready var timer = $Timer
@onready var label = $Label
var Upgrade = false
func _ready():
	# use this to start it at a specific tim unless autostart yknow
	$Timer.start()

func time_left_to_live():
	var time_left = timer.time_left
	var minute = floor(time_left / 60)
	var second = int(time_left) % 60
	return [minute, second]

func _process(_delta):
	label.text = '%02d:%02d' % time_left_to_live()
	if Globals.timereset == true and Globals.death == false:
		$Timer.start()
		Globals.timereset = false
	if Globals.death == true:
		$Timer.stop()

func _on_timer_timeout():
	print("me when your me when your mum me when your mum")
	$Timer.stop()
	Globals.ween = true
