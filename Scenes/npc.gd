extends Area2D

@export var price := 2

@onready var prompt: Label = $Prompt
var player_in_range: Node = null

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	prompt.visible = false

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_in_range = body
		prompt.visible = true

func _on_body_exited(body):
	if body == player_in_range:
		player_in_range = null
		prompt.visible = false

func _unhandled_input(event):
	if player_in_range and event.is_action_pressed("interact"):
		trade()

func trade():
	if player_in_range.coins >= price:
		player_in_range.coins -= price
		player_in_range.eat_glowberry()
		prompt.text = "Thanks!"
	else:
		prompt.text = "Need %d coins" % price
	await get_tree().create_timer(1.0).timeout
	prompt.text = "E: %d coins → Glowberry" % price
