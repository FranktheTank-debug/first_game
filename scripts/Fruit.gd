extends Area2D

@onready var sprite = $Sprite2D
@onready var game_manager = %Gamemanager
@export var region_rect: Rect2   = Rect2(0, 0, 16,16)
@export var type: int
@onready var power_up = $powerUp

# Called when the node enters the scene tree for the first time.
func _ready():
	#If you don't see a power up it's because you haven't set anything for the rect region
	sprite.region_enabled = true        # Enable region mode
	sprite.region_rect = region_rect




func _on_body_entered(body):
	#players physics collision is on layer 2
	if type == 0:
		game_manager.powerUps[0] = true;
	power_up.play()
	hide()  # Hide immediately so it can't be picked up twice
	await power_up.finished
	queue_free()
