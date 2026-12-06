extends Node2D

@onready var player = $Player
@onready var hud = $HUD

func _ready():
	player.hp_changed.connect(hud.set_hp)
	player.coins_changed.connect(hud.set_coins)
	hud.set_hp(player.hp)
	hud.set_coins(player.coins)
