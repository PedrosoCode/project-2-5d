extends CharacterBody3D

@onready var anim = $Animate

var current_dir := -1

func _ready():
	anim.play("front")

func _process(delta):
	var camera = get_viewport().get_camera_3d()

	# Billboard (mantém o sprite olhando para a câmera)
	#look_at(camera.global_position, Vector3.UP)

	var target = camera.global_position
	target.y = $Animate.global_position.y

	$Animate.look_at(target, Vector3.UP)

	# Vetor do inimigo para a câmera
	var to_camera = (camera.global_position - global_position).normalized()

	# Frente REAL do inimigo
	var enemy_forward = -transform.basis.z

	# Ângulo relativo entre a frente do inimigo e a câmera
	var angle = atan2(
		enemy_forward.cross(to_camera).y,
		enemy_forward.dot(to_camera)
	)

	var angle_deg = rad_to_deg(angle)

	if angle_deg < 0:
		angle_deg += 360

	var dir = int(round(angle_deg / 45.0)) % 8

	if dir != current_dir:
		current_dir = dir
		_update_sprite(dir)
		$RayCast3D.target_position = Vector3(0, 0, -2)


func _update_sprite(dir: int):
	match dir:

		# Frente
		0:
			anim.play("front-walk")

		# Frente direita
		1:
			anim.play("front_right")

		# Direita
		2:
			anim.play("side-walk")

		# Costas direita
		3:
			anim.play("back_right")

		# Costas
		4:
			anim.play("back")
			
		# Costas esquerda
		5:
			anim.play("back_left")

		# Esquerda
		6:
			anim.play("side-walk")

		# Frente esquerda
		7:
			anim.play("front_left")
