extends Area2D
@onready var timer = $Timer
@onready var died = $died
@onready var collision_shape_2d = $CollisionShape2D


@export var collision_shape: Shape2D = WorldBoundaryShape2D.new()
@export var radius:= 8.25
@export var speed : int = 0
@export var movingSpeed :int = 100

func _ready():
	collision_shape_2d.shape = collision_shape
	if collision_shape is CircleShape2D:
		var circle = collision_shape_2d.shape as CircleShape2D
		circle.radius = radius
		
func _process(delta):
	position.y -= delta * speed
	
func _on_body_entered(body):
	if body.collision_layer == 2:
		timer.start()
		died.play()
	
func _on_timer_timeout():
	get_tree().reload_current_scene()
	

func _on_area_2d_body_entered(body):
	speed = movingSpeed
