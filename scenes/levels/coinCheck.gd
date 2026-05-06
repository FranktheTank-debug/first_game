extends Area2D
@onready var ui = %UI
@export var amount : int = 1
@onready var gamemanager = %Gamemanager




func _on_body_entered(body):
	if gamemanager.coinAmount < amount:
		ui.activateWarning(amount)
