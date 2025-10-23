extends CharacterBody2D

const PATROL_SPEED = 100.0
const CHASE_SPEED = 200.0
const GRAVITY = 980.0
const DETECTION_RANGE = 200.0  # Distância para detectar o player
const FLOOR_ACCELERATION = 20.0  # Aceleração no chão

@onready var sprite = $AnimatedSprite2D
@onready var animation = $AnimatedSprite2D

var initial_position: Vector2
var patrol_direction: int = 1  # 1 para direita, -1 para esquerda
var patrol_limit: float = 150.0  # Metade da área de patrulha (300/2)
var player: Node2D = null
var current_speed: float = 0.0

func _ready() -> void:
	initial_position = global_position
	# Adiciona ao grupo de inimigos
	add_to_group("enemies")
	# Tenta encontrar o player na cena
	player = get_node_or_null("../../player/character_body_2d")
	if not player:
		player = get_node_or_null("/root/Level/Player")

func _physics_process(delta: float) -> void:
	# Aplica gravidade
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	else:
		velocity.y = 1  # Pequena força para manter contato com o chão
	
	var target_speed = 0.0
	var move_direction = patrol_direction
	
	if is_on_floor():  # Só move se estiver no chão
		if player:
			var distance_to_player = global_position.distance_to(player.global_position)
			if distance_to_player < DETECTION_RANGE:
				# Persegue o player
				target_speed = CHASE_SPEED
				move_direction = sign(player.global_position.x - global_position.x)
			else:
				# Patrulha normal
				target_speed = PATROL_SPEED
				var patrol_distance = global_position.x - initial_position.x
				if abs(patrol_distance) > patrol_limit:
					patrol_direction *= -1
					move_direction = patrol_direction
		
		# Suaviza a velocidade
		current_speed = move_toward(current_speed, target_speed * move_direction, FLOOR_ACCELERATION)
		velocity.x = current_speed
		
		# Atualiza a direção e animação do sprite
		if sprite and animation:
			sprite.flip_h = velocity.x < 0
			if abs(velocity.x) > 10:
				animation.play("run")
			else:
				animation.play("idle")
	
	move_and_slide()
	
	# Verifica colisão com o player
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider() == player:
			player.die() # Chama a função die() do player
