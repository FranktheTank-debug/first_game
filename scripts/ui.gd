extends Control
@onready var label = $CoinBox/Label
@onready var warning = $warning
@onready var not_enough_money = $"audio/not enough money"
@onready var remove_pop_up = $timers/removePopUp
@onready var dialogueBox = $Dialogue
@onready var dialogueName = $Dialogue/Name
@onready var dialogue = $Dialogue/Dialogue


# Called when the node enters the scene tree for the first time.
func changeCoinAmount(amount):
	label.text = str(amount)
	
func activateWarning(amount):
	warning.text = "<- You need " + str(amount) + " or more coins to move past here"
	warning.visible = true
	not_enough_money.play()
	remove_pop_up.start()
	
func _on_remove_pop_up_timeout():
	warning.visible = false
	

func toggleDialogueBox():
	dialogueBox.visible = !dialogueBox.visible

func addDialogueName(characterName):
	dialogueName.text = characterName 
	
func addDialogueSentence(sentence):
	dialogue.text = sentence

