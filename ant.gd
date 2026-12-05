extends CharacterBody2D

@export var speed = 40.0       # Patrol speed
@export var acceleration := 8.0
@export var patrol_distance = 100.0   # Patrol range (pixels left/right of the start point)

var can_attack = true

func _ready():
	pass

func _physics_process(delta):
	patrol(delta)
	
func patrol(delta : float):
	var direction := 1
	if direction:
		velocity.x += direction * speed / acceleration
	else:
		if velocity.x < 0:
			velocity.x += speed / acceleration
			velocity.x = clamp(velocity.x, -speed, 0)
		elif velocity.x > 0:
			velocity.x -= speed / acceleration
			velocity.x = clamp(velocity.x, 0, speed)
	
	velocity.x = clamp(velocity.x, -speed, speed)

func attack():
	pass
	
func animate():
	pass
	
func 
