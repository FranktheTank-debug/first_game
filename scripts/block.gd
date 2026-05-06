extends StaticBody2D

@export var region_rect: Rect2 = Rect2(0,32, 16, 16)   
@export var type: int
@onready var sprite = $Sprite2D
@onready var animation_player = $AnimationPlayer
@onready var coin = $Coin
@onready var hit = $hit
@onready var downRay = $RayCast2D

var gotHit = false

func _ready():
	sprite.region_enabled = true        # Enable region mode
	sprite.region_rect = region_rect
	
func got_hit():
	#If it's a question block
		if type ==0:
			coin.playCoinSFX()
			animation_player.play("coin_collect")
			sprite.region_rect = Rect2(Vector2(0,16), Vector2(16,16))
			gotHit = true
			return 0
		if type == 1:
			sprite.region_rect = Rect2(Vector2(0,16), Vector2(16,16))
			gotHit = true
