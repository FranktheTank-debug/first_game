extends Area2D

@onready var sprite = $AnimatedSprite2D
@onready var ui = %UI
const CREDITS = preload("res://scenes/levels/credits.tscn")

var sentences
var is_active 
var i = 0
var size

func _unhandled_input(event):
	if is_active and event.is_action_pressed("ui_accept") and i <= sentences.size():
		print("Advance dialogue")
		if is_active and i == sentences.size():
			is_active = false
			ui.toggleDialogueBox()
			sprite.play("kissing")
		else:
			ui.addDialogueSentence(sentences[i])
			i += 1 
		
func _on_body_entered(body):
	body.queue_free()
	sprite.offset.y -= 9
	sprite.flip_h = !sprite.flip_h
	sprite.play("kissing_idle")
	ui.toggleDialogueBox()
	ui.addDialogueName("Princess")
	sentences = ["Thank you for saving me.", "Now take off your helmet for your reward."]
	ui.addDialogueSentence(sentences[i])
	i += 1
	is_active = true
	
	


func _on_animated_sprite_2d_animation_finished():
	if sprite.animation == "kissing":
		get_tree().change_scene_to_packed(CREDITS)
