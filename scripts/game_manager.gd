extends Node


@onready var ui = %UI

@export var coinAmount : int = 0;
@export var can_shoot: bool = false;

var powerUps = [false,false,false,false]

func _process(delta):
	ui.changeCoinAmount(coinAmount)


