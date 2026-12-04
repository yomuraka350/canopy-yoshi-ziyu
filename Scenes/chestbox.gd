extends Area2D

@export var reward_scene: PackedScene
@export var reward_count := 1

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var spawn_point: Marker2D = $SpawnPoint

var opened := false
var player_in_range := false

func _ready():
	anim.play("closed")
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_in_range = true

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_in_range = false

func _unhandled_input(event):
	if player_in_range and not opened and event.is_action_pressed("interact"):
		open()

func open():
	opened = true
	anim.play("open")
	await anim.animation_finished
	for i in reward_count:
		spawn_reward(i)

func spawn_reward(i: int):
	if reward_scene == null:
		return
	var item = reward_scene.instantiate()
	get_parent().add_child(item)
	item.global_position = spawn_point.global_position + Vector2(i * 12, 0)
