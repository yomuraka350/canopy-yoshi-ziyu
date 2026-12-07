extends CharacterBody2D
class_name Enemy

@export var speed : float = 40.0       # Patrol speed
@export var acceleration : float = 8.0
@export var patrol_distance : float = 100.0   # Must be positive. Patrolling always starts left to right.

var starting_position : Vector2
var can_attack := true
var direction := 1
var dying := false

func _ready():
	starting_position = position
	$AnimationPlayer.play("RESET")

func _physics_process(delta):
	patrol()
	apply_gravity(delta)
	animate()

	move_and_slide()

func patrol():
	if !dying:
		if direction:
			velocity.x += direction * speed / acceleration
			if (position.x >= starting_position.x + patrol_distance && direction == 1) || (position.x <= starting_position.x && direction == -1):
				direction = 0
				$"Patrol Pause".start()

		else:
			if velocity.x < 0:
				velocity.x += speed / acceleration
				velocity.x = clamp(velocity.x, -speed, 0)
			elif velocity.x > 0:
				velocity.x -= speed / acceleration
				velocity.x = clamp(velocity.x, 0, speed)

		velocity.x = clamp(velocity.x, -speed, speed)

func apply_gravity(delta : float):
	if not is_on_floor():
		velocity += get_gravity() * delta

func animate():
	if !dying:
		if velocity.x > 0:
				$AnimatedSprite2D.flip_h = false
		elif velocity.x < 0:
			$AnimatedSprite2D.flip_h = true

		if direction:
				$AnimatedSprite2D.play("walk")
		else:
			$AnimatedSprite2D.play("default")

# Plays death animation and deletes self
func die():
	print("Enemy died")
	$"Death SFX".play()
	dying = true
	velocity.x = 0
	
	$AnimationPlayer.play("dead")
	$AnimatedSprite2D.play("dead")
	await $AnimationPlayer.animation_finished
	queue_free()

# Pauses and switches patrol directions
func _on_patrol_pause_timeout() -> void:
	if position.x >= starting_position.x + patrol_distance:
		direction = -1
	else:
		direction = 1

# Attacking funcion
func _on_attack_area_body_entered(body: Node2D) -> void:
	if body is Player && !dying:
		body.take_damage(self)
