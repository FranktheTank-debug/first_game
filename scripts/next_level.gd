extends Area2D
@onready var timer = $Timer
@onready var next_level = $nextLevel
@onready var kill_zone = %KillZone
@export var next_level_scene: PackedScene
@export var time : float = 0.41
@export var nextLevelSeqBool = true
func _ready():
	timer.wait_time = time
	
func _on_body_entered(body):
	if nextLevelSeqBool:
		next_level.play()
		timer.start()
	kill_zone.speed = 0
	print("kill zone stopped")

func _on_timer_timeout():
	get_tree().change_scene_to_packed(next_level_scene)
	
