extends CharacterBody2D


@export var leftLimit : int = -10000000
@export var topLimit : int = -10000000
@export var rightLimit : int = 10000000
@export var bottomLimit : int = 10000000

@onready var sprite = $AnimatedSprite2D;
@onready var game_manager = %Gamemanager;
@onready var jump = $audio/jump
@onready var tilemap = $"../TileMap"
@onready var walk = $audio/walk
@onready var blockCheckRay = $RayCast2D
@onready var dash_again_timer = $dash_again_timer
@onready var breakable_rays = $BreakableRays
@onready var no_money = $"audio/no money"
@onready var camera_2d = $Camera2D
@onready var audioShot = $audio/shoot
@onready var shoot_again_timer = $shoot_again_timer
@onready var arrow = $arrow
@onready var flag = %Flag
@onready var arrow_sprite = $arrow/arrowSprite


var coinScene = preload("res://scenes/coin.tscn")



var last_direction = 0;
var last_direction_time = 0;
var justPressed = false
var sprint = false
var hitQuestionBlock = false
#this is the amount of time needed to detect a double tap for sprinting
const SPRINTTHRESHOLD = 0.25;
var can_dash = true
var can_shoot

const SPEED = 200.0
const JUMP_VELOCITY = -300.0
const SPRINT_SPEED = 300 
const DASH_SPEED = 300
var dashing = false 
var show_map = false
# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")


func _ready():
	
	camera_2d.limit_left = leftLimit
	camera_2d.limit_bottom = bottomLimit
	camera_2d.limit_right = rightLimit
	camera_2d.limit_top = topLimit
	can_shoot = game_manager.can_shoot
	
func breakBlocks():
	for breakableRay in breakable_rays.get_children():
		var collider = breakableRay.get_collider()
		if collider is TileMap:
			var hit_pos =  breakableRay.get_collision_point()
			var tilemap : TileMap = collider
			var local_pos = tilemap.to_local(hit_pos - breakableRay.get_collision_normal() * 0.1)
			var cell = tilemap.local_to_map(local_pos)
			tilemap.set_cell(0, cell, -1)
			velocity.y += -10
			velocity.x  = last_direction * DASH_SPEED
			
			
func shoot_coin(dir):
	var coin = coinScene.instantiate()
	coin.position = global_position  # shoot from this node's position
	coin.position.y -= 6
	get_parent().add_child(coin)
	audioShot.play()
	coin.shot(dir)

func present_arrow(ray):
	var dir = ray.normalized()
	var pos =  dir * 50 
	pos.y -= 4
	var radians_x = -1 * acos(dir.x)
	var radians_y = asin(dir.y)
	arrow.position = pos
	arrow.rotation=  radians_y
	if dir.x <= 0 :
		if dir.y <= 0:
			arrow.rotation=  radians_x
		else:
			print("in quadrant 3")
			arrow.rotation= -1 * radians_x
	else:
		arrow.rotation= radians_y
		

func show_dir_to_end():
	if flag:
		var space_state = get_world_2d().direct_space_state
		var ray = flag.global_position- global_position
		if ray.length() > 50 :
			present_arrow(ray)
		else:
			show_map = false
			arrow.visible = show_map
			
	else:
		print("need to add flag to this scene")


func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta
		#This is for hitting question blocks 
		var block = blockCheckRay.get_collider()
		if block and !hitQuestionBlock and !block.gotHit and velocity.y <0:
			hitQuestionBlock = true
			if block.got_hit() ==0:
				game_manager.coinAmount += 1
			
	else:
		hitQuestionBlock = false;
	# Handle jump.
	
	if Input.is_action_just_pressed("jump") and game_manager.coinAmount > 0:
		velocity.y = JUMP_VELOCITY
		game_manager.coinAmount -= 1
		jump.play()
	elif Input.is_action_just_pressed("jump") and game_manager.coinAmount == 0:
		no_money.play()


	
	
	var direction = Input.get_axis("ui_left", "ui_right")
	var shootDirection = Vector2(Input.get_axis("shoot_left", "shoot_right"), Input.get_axis( "shoot_up", "shoot_down"))
	last_direction_time += delta
	
	if Input.is_action_just_pressed("roll") and game_manager.powerUps[0] and can_dash:
			dashing = true
			sprite.play("roll")
			velocity.x = direction * DASH_SPEED
		
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
	
	if Input.is_action_just_pressed("show_dir"):
		show_map = !show_map
		arrow.visible = show_map
		
	if show_map:
		show_dir_to_end()
		
	if direction and !dashing:
		if direction == last_direction and last_direction_time <= SPRINTTHRESHOLD and justPressed :
			sprint = true
		sprite.play("run")
		sprite.speed_scale = 1
		velocity.x = direction * SPEED
		sprite.flip_h = direction == -1
		last_direction_time = 0
		last_direction = direction
		justPressed = false
	elif !dashing:
		sprite.play("idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)
		justPressed = true
		if last_direction_time > 0.03:
			sprint = false
	elif dashing:
		breakBlocks()
	
	if shootDirection and can_shoot and game_manager.coinAmount > 0:
		var shotDir = shootDirection.normalized()
		shoot_coin(shotDir);
		can_shoot = false
		shoot_again_timer.start()
		game_manager.coinAmount -= 1
		
	elif  shootDirection and can_shoot and game_manager.coinAmount == 0:
		no_money.play()
		can_shoot = false
		shoot_again_timer.start()
	
	if sprite.animation == "roll" and sprite.frame == 7:
		dashing = false
		
	move_and_slide()



func _on_dash_again_timer_timeout():
	can_dash = true






func _on_shoot_again_timer_timeout():
	can_shoot = true
