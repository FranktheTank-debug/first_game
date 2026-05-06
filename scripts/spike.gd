extends Area2D


@export var speed : int


var falling = false
var g = ProjectSettings.get_setting("physics/2d/default_gravity")
@onready var died = $died
@onready var timer = $Timer


func _process(delta):
	if falling:
		position.y += speed * delta


func _on_area_2d_body_entered(body):
	falling = true;


func _on_body_entered(body):
	if body is TileMap and falling:
			queue_free()
	else:
		if body.get_name() == "Player":
			timer.start()
			died.play()
	
func _on_timer_timeout():
	get_tree().reload_current_scene()

