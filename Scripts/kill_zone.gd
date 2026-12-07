extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.take_damage()
		body.respawn_safe()
	elif body is Enemy:
		body.die()
