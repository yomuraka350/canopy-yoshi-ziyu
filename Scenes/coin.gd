extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	print("coin 碰到：", body.name)
	if body.is_in_group("player"):
		body.coins += 1
		queue_free()
