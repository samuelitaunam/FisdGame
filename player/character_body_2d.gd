extends CharacterBody2D

signal player_died

const SPEED = 200.0
const JUMP_VELOCITY = -600.0

var is_jumping = false
var is_alive = true

@onready var animation := $AnimatedSprite2D as AnimatedSprite2D

func die() -> void:
	if not is_alive:
		return
		
	is_alive = false
	animation.play("dead_player") # Certifique-se de ter esta animação
	emit_signal("player_died")
	# Você pode adicionar um timer para reiniciar o nível
	await get_tree().create_timer(1.0).timeout
	# Reinicia o nível atual
	get_tree().reload_current_scene()

func _physics_process(delta: float) -> void:
	if not is_alive:
		return
		
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		is_jumping = true
	elif is_on_floor():
		is_jumping = false
		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		animation.scale.x = direction
		if !is_jumping:
			animation.play("run_player")
		elif is_jumping:
			animation.play("jump_player")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		animation.play("idle_player")

	move_and_slide()
	
	# Verifica colisão com inimigos
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		
		# Verifica se colidiu com um inimigo (procura pelo nome do node ou grupo)
		if collider.is_in_group("enemies") or collider.name.begins_with("inimigo"):
			die()
