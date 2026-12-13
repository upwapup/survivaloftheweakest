extends AnimatedSprite2D
var e = false
@export var pulse_color: Color = Color.AQUA #omg aqua like aqua deltarune omg
@export var pulse_duration: float = 0.5

var tween: Tween

func _process(float):
	if Globals.death == false and Globals.Iframes == true and e == false:
		e = true
		start_pulse()
		await tween.finished
		print("3")
		Globals.Iframes = false
		e = false

func start_pulse() -> void:
	if tween:
		tween.kill()
	tween = create_tween()
	tween.set_loops(1)
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, "modulate", pulse_color, pulse_duration)
	tween.tween_property(self, "modulate", Color.WHITE, pulse_duration)

func stop_pulse() -> void:
	if tween:
		tween.kill()
