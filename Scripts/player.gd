extends CharacterBody2D
class_name Player

## TODO Fine tune movement, now with delta

@export var speed : float = 128.0
@export var acceleration : float = 12.0 # Higher values make you tankier
@export var slam_velocity : float = -400.0
var hp := 3
var last_safe_position : Vector2
signal hp_changed(value)
signal coins_changed(value)

var hp := 3:
	set(v):
		hp = clampi(v, 0, 3)
		hp_changed.emit(hp)

var coins := 0:
	set(v):
		coins = v
		coins_changed.emit(coins)

var attacking := false
var spinning := false
var is_invincible := false

func _ready():
	$AnimatedSprite2D.play("default")
	$AnimationPlayer.play("RESET")

func _physics_process(delta):
	get_input()
	apply_gravity(delta)
	animate()
	set_last_safe_position()
	
	move_and_slide()

func get_input():
	var direction := Input.get_axis("move_left", "move_right")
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
	
	if Input.is_action_just_pressed("attack") && is_on_floor() && !attacking:
		slam()
	
func apply_gravity(delta : float):
	if not is_on_floor():
		velocity += get_gravity() * delta

# Animation handler
func animate():
	var direction := Input.get_axis("move_left", "move_right")
	if !attacking:
		if direction == 1:
			$AnimatedSprite2D.flip_h = false
		elif direction == -1:
			$AnimatedSprite2D.flip_h = true
		
	if is_on_floor() && !attacking:
		if spinning == true:
			spinning = false
			
		if direction:
			$AnimatedSprite2D.play("walk")
		else:
			$AnimatedSprite2D.play("default")

# Player's main mechanic; both an attack and jump
func slam():
	# Keeps attack to one side
	if $AnimatedSprite2D.flip_h:
		$"Attack Area".scale.x = -1
	else:
		$"Attack Area".scale.x = 1
	
	attacking = true
	$AnimatedSprite2D.play("slam")
	play_sound_randomized($"Slam SFX", 0.9, 1.1)
	await get_tree().create_timer(2.0/18.0).timeout
	$"Attack Area/Slam Particles".restart()
	$"Attack Area/Slam Particles".emitting = true
	$"Attack Area".monitoring = true
	await get_tree().create_timer(1.0/18.0).timeout
	$"Attack Area".monitoring = false
	
	# Coyote-frames, kind of
	if velocity.y < 0:
		velocity.y = 0
		
	velocity.y += slam_velocity
	
	await $AnimatedSprite2D.animation_finished # Might cause issues
	$AnimatedSprite2D.play("spin")
	spinning = true
	attacking = false

# Hurts enemy if attack lands
func _on_attack_hitbox_body_entered(body: Node2D) -> void:
	if body is Enemy:
		body.die()

# Applies damage and knockback (If applicable) to player
func take_damage(enemy : Enemy = null):
	if !is_invincible:
		print("Took damage")
		$"Hurt SFX".play()
		hp -= 1
		if hp <= 0:
			die()
			return
		i_frames()
		if enemy:
			velocity.x += 1000.0 * sign(position.x - enemy.position.x)

func die():
	set_physics_process(false)
	await get_tree().create_timer(0.5).timeout
	get_tree().reload_current_scene()
# Makes the player invincible for a time
func i_frames(duration : float = 2.0):
	is_invincible = true
	$AnimationPlayer.play("Invincible")
	await get_tree().create_timer(duration).timeout
	$AnimationPlayer.play("RESET")
	is_invincible = false

# Plays a given sound at a randomized pitch
func play_sound_randomized(sfx : AudioStreamPlayer2D, x : float, y : float):
	sfx.pitch_scale = randf_range(x, y)
	sfx.play()

# Get last known position where player is on ground
func set_last_safe_position():
	if is_on_floor():
		last_safe_position = position

func respawn_safe():
	position = last_safe_position
	velocity = Vector2(0, 0)

@onready var glow_light: PointLight2D = $GlowLight
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
var glow_tween: Tween

const GLOW_DURATION := 20.0
const GLOW_ENERGY := 1.6

func eat_glowberry():
	if glow_tween:
		glow_tween.kill()
	# 亮起
	var t_on = create_tween().set_parallel(true)
	t_on.tween_property(glow_light, "energy", GLOW_ENERGY, 0.5)
	t_on.tween_property(sprite, "modulate", Color(1.8, 1.8, 1.4), 0.5)
	await t_on.finished
	await get_tree().create_timer(GLOW_DURATION).timeout
	var t_off = create_tween().set_parallel(true)
	t_off.tween_property(glow_light, "energy", 0.0, 2.0)
	t_off.tween_property(sprite, "modulate", Color.WHITE, 2.0)

var glowberry_count := 0
