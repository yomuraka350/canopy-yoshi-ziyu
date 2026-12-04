extends CharacterBody2D
class_name Player

## TODO Fine tune movement, now with delta

@export var speed := 128.0
@export var acceleration := .125 # Higher values make you tankier
@export var slam_velocity := -400.0
var hp := 3

var attacking := false
var spinning := false

func _ready():
	$AnimatedSprite2D.play("default")

func _physics_process(delta):
	get_input(delta)
	apply_gravity(delta)
	animate()
	move_and_slide()

func get_input(delta : float):
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x += direction * speed / acceleration * delta
	else:
		if velocity.x < 0:
			velocity.x += speed / acceleration * delta
			velocity.x = clamp(velocity.x, -speed, 0)
		elif velocity.x > 0:
			velocity.x -= speed / acceleration * delta
			velocity.x = clamp(velocity.x, 0, speed)
	
	velocity.x = clamp(velocity.x, -speed, speed)
	
	if Input.is_action_just_pressed("attack") && is_on_floor() && !attacking:
		slam()
	
func apply_gravity(delta : float):
	if not is_on_floor():
		velocity += get_gravity() * delta
		
func animate():
	if !attacking:
		if velocity.x > 0:
			$AnimatedSprite2D.flip_h = false
		elif velocity.x < 0:
			$AnimatedSprite2D.flip_h = true
		
	if is_on_floor() && !attacking:
		if spinning == true:
			spinning = false
			
		var direction := Input.get_axis("move_left", "move_right")
		if direction:
			$AnimatedSprite2D.play("walk")
		else:
			$AnimatedSprite2D.play("default")
		
func slam():
	attacking = true
	$AnimatedSprite2D.play("slam")
	await get_tree().create_timer(2.0/12.0).timeout
	velocity.y += slam_velocity
	await $AnimatedSprite2D.animation_finished # Might cause issues
	$AnimatedSprite2D.play("spin")
	spinning = true
	attacking = false

func _on_attack_hitbox_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
