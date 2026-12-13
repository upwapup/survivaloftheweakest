extends Node2D
@export var point_1: Vector2 = Vector2(-2736,-2992)
@export var point_2: Vector2 = Vector2(3584,3440)
@onready var powerup_blueprint: Resource = preload("res://bomb.tscn")
@onready var anim = $Bomb

func get_random_point_inside(p1: Vector2, p2: Vector2) -> Vector2:
	var x_value: float = randf_range(p1.x, p2.x)
	var y_value: float = randf_range(p1.y, p2.y)
	var random_point_inside: Vector2 = Vector2(x_value, y_value)
	return(random_point_inside)
	
func spawn_bombs():
	var powerup_instance: Node = powerup_blueprint.instantiate()
	add_child(powerup_instance)
	var spawn_location: Vector2 = get_random_point_inside(point_1, point_2)
	powerup_instance.set_position(spawn_location)
func _ready() -> void:
	randomize()
	$Timer.start()

func _process(_delta):
	$Timer.wait_time = Globals.timecount


func _on_timer_timeout() -> void:
	if Globals.WaveCount >= 10:
		spawn_bombs()
		Globals.BOMB = true
