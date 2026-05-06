extends AnimatableBody2D

@onready var sprite = $Sprite2D

@export var region_rect: Rect2   = Rect2(16, 0, 32,10)
# Called when the node enters the scene tree for the first time.
func _ready():
	#If you don't see a power up it's because you haven't set anything for the rect region
	sprite.region_enabled = true        # Enable region mode
	sprite.region_rect = region_rect
