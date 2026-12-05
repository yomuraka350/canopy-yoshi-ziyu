extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	print("碰到：", body.name, " 在player组：", body.is_in_group("player"))
	if body.is_in_group("player"):
		body.eat_glowberry()
		queue_free()
