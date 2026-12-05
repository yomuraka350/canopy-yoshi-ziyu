extends CharacterBody2D
class_name Enemy

@export var speed := 40.0       # Patrol speed
@export var acceleration := 0.25
@export var patrol_distance := 100.0   # Must be positive. Patrolling always starts left to right.

var starting_position : Vector2
var can_attack = true
var direction := 1

func _ready():
	starting_position = position

func _physics_process(delta):
	patrol(delta)
	apply_gravity(delta)
	animate()
<<<<<<< HEAD
<<<<<<< HEAD

	move_and_slide()

func patrol(delta : float):

=======
=======
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
	
	move_and_slide()
	
func patrol(delta : float):
	
<<<<<<< HEAD
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
=======
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
	if direction:
		velocity.x += direction * speed / acceleration * delta
		if (position.x >= starting_position.x + patrol_distance && direction == 1) || (position.x <= starting_position.x && direction == -1):
			direction = 0
			$"Patrol Pause".start()
<<<<<<< HEAD
<<<<<<< HEAD

=======
			
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
=======
			
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
	else:
		if velocity.x < 0:
			velocity.x += speed / acceleration * delta
			velocity.x = clamp(velocity.x, -speed, 0)
		elif velocity.x > 0:
			velocity.x -= speed / acceleration * delta
			velocity.x = clamp(velocity.x, 0, speed)
<<<<<<< HEAD
<<<<<<< HEAD

=======
	
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
=======
	
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
	velocity.x = clamp(velocity.x, -speed, speed)

func apply_gravity(delta : float):
	if not is_on_floor():
		velocity += get_gravity() * delta
<<<<<<< HEAD
<<<<<<< HEAD

=======
	
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
=======
	
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
func animate():
	if velocity.x > 0:
			$AnimatedSprite2D.flip_h = false
	elif velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
<<<<<<< HEAD
<<<<<<< HEAD

=======
		
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
=======
		
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
	if direction:
			$AnimatedSprite2D.play("walk")
	else:
		$AnimatedSprite2D.play("default")

<<<<<<< HEAD
<<<<<<< HEAD
# Plays death animation and deletes self
=======
#Plays death animation and deletes self
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
=======
#Plays death animation and deletes self
>>>>>>> parent of b2b4343 (Revert "Merge branch 'main' into ziyu")
func die():
	print("Enemy died")	## TODO: Implement this
	queue_free()

# Pauses and switches patrol directions
func _on_patrol_pause_timeout() -> void:
	if position.x >= starting_position.x + patrol_distance:
		direction = -1
	else:
		direction = 1

# Attacking funcion
func _on_attack_area_body_entered(body: Node2D) -> void:
	if body is Player:
		body.take_damage(self)
