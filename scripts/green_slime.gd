extends CharacterBody2D
@onready var spriteGreen = $AnimatedSprite2D
@onready var spritePurple = $AnimatedSprite2D2
@onready var raysParent: Node2D = $Rays
@export var type : int = 0
@export var direction = Vector2(1, 0) 
@export var SPEED : int = 50
@onready var switch_dir = $switchDir
@onready var kill_zone = $KillZone

#0 is a green slime and 1 is a purple slime 



var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var dying = false
var indexColliding : int = 4
var sprite
var rays
var canSwitchDir = true
var rayDirection : int

func changeDirectionRay():
	if direction == Vector2(1,0):
		rayDirection = 0
	elif direction == Vector2(0,1):
		rayDirection = 1
	elif direction == Vector2(-1,0):
		rayDirection = 2
	elif direction == Vector2(0,-1):
		rayDirection = 3

		
func _ready():
	rays = raysParent.get_children()
	if type == 0:
		sprite = spriteGreen
		spritePurple.visible = false
	elif type == 1:
		sprite = spritePurple
		spriteGreen.visible = false
	sprite.play("walk")

	changeDirectionRay()    

func gotHit():
	if !dying:
		sprite.play("hurt")
		kill_zone.queue_free()
		sprite.speed_scale = 2
		dying = true

func switchDirectionFunc():
	direction *= -1
	sprite.flip_h = direction[0] == -1
	changeDirectionRay()
	canSwitchDir = false;
	switch_dir.start();
	
func _physics_process(delta):
	if !dying:
		if type == 0:
			var collider = rays[rayDirection].get_collider();
			#if it's colliding with an object or if it's off the ground switch the direction
				
			if (collider || not rays[1].is_colliding()) and canSwitchDir:
				switchDirectionFunc()
			
			#at the end of the walk animation replay it 
			if sprite.animation == "walk" and sprite.frame == 3:
				sprite.speed_scale = 1
				sprite.play("walk")
			
		elif type == 1:
			var i = 0
			var justChanged = false
			
			for ray in rays:
				if  ray.is_colliding():
					if !justChanged:
						indexColliding = i 
						justChanged = true
					else:
						#if it was just changed that means two colliders are collding with walls
						var current_target_pos =  ray.get_collision_point()
						var i_target_pos = rays[i].get_collision_point()
						if  current_target_pos.x != -1 *i_target_pos.x and current_target_pos.y != -1 *i_target_pos.y:
							#based on geometry if one of the rays is down then you must go up and down otherwise for a two collision thing
							if rays[1] == rays[i] || ray == rays[1]:
								direction = Vector2(0,-1)
							else:
								direction = Vector2(0,1)
				i += 1

								
								
			if !justChanged:
				if indexColliding != 4:
					if indexColliding == 0:
						direction = Vector2(1,0)
					elif indexColliding ==1:
						direction = Vector2(0,1)
					elif indexColliding == 2:
						direction = Vector2(-1,0)
					elif indexColliding == 3:
						direction = Vector2(0,-1)
					changeDirectionRay();
					indexColliding = 4
			

			
		if direction[0] != 0:
			velocity.x = direction[0] * SPEED
		else:
			velocity.y = direction[1] * SPEED
			
	else:
		if sprite.animation == "hurt" and sprite.frame == 3:
			queue_free()
	move_and_slide()
	


func _on_switch_dir_timeout():
	canSwitchDir = true

