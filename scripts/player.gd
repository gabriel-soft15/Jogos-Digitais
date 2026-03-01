extends CharacterBody2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D


const SPEED = 100.0
const JUMP_VELOCITY = -300.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if is_on_floor():
		if direction > 0:
			anim.flip_h = false
			anim.play("walk")
		elif direction < 0:
			anim.flip_h = true
			anim.play("walk")
		else:
			anim.play("idle")
	else:
		anim.play("jump")
	move_and_slide()

@onready var texto_derrota: Label = $"../CanvasLayer/texto_derrota"

func _on_zona_morte_body_entered(body):
	if body.name == "Player":
		# Mostra a mensagem na tela
		texto_derrota.visible = true
		
		# Espera um pouco para o jogador ler
		await get_tree().create_timer(1.0).timeout
		
		# Reinicia
		get_tree().reload_current_scene()
# O % faz o script achar o nó em qualquer lugar da cena
@onready var aviso_fase_2 = %AvisoFase2 

func _on_gatilho_fase_2_body_entered(body: Node2D) -> void:
	# 1. Verifica se quem entrou foi o Player
	if body.name == "Player" or body.is_in_group("player"):
		print("Sucesso! Entrou na Fase 2")
		
		# 2. Mostra o texto usando a variável que você já criou
		aviso_fase_2.show() # .show() é o mesmo que .visible = true
		
		# 3. Espera os 3 segundos
		await get_tree().create_timer(3.0).timeout
		
		# 4. Esconde o texto
		if is_instance_valid(aviso_fase_2):
			aviso_fase_2.hide()
		
		# 5. DELETA O GATILHO DE FORMA SEGURA
		# Em vez de usar %, vamos usar o dono do sinal (self) se o script estivesse no gatilho,
		# mas como está no Player, vamos apenas conferir se o nó existe antes de apagar.
		var gatilho = get_node_or_null("/root/Game/GatilhoFase2")
		if gatilho:
			gatilho.queue_free()
