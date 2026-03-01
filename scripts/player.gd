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
	if body.name == "Player":
		# Esse comando fecha a fase azul e abre a vermelha
		get_tree().change_scene_to_file("res://fase_2.tscn")
