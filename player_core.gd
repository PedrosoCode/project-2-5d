extends CharacterBody3D

@export var speed := 5.0
@export var mouse_sensitivity := 0.003

@onready var head = $Head
@onready var Animate = $AnimateHand



func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	Animate.play("Idle")

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sensitivity)

		head.rotate_x(-event.relative.y * mouse_sensitivity)

		head.rotation.x = clamp(
			head.rotation.x,
			deg_to_rad(-90),
			deg_to_rad(90)
		)

func _physics_process(delta):
	var direction := Vector3.ZERO
	
	if Input.is_action_just_pressed("shoot"):
		Animate.play("Shoot")
		var bullet = preload("res://Bullet.tscn").instantiate()

		get_tree().current_scene.add_child(bullet)

		bullet.global_position = $Muzzle_Marker3D.global_position
		bullet.setup(
			-$Head.global_transform.basis.z,
			self,
			20,
			30.0
		)

	if Input.is_action_pressed("walk_back"):
		direction.z -= 1

	if Input.is_action_pressed("walk_front"):
		direction.z += 1

	if Input.is_action_pressed("walk_left"):
		direction.x -= 1

	if Input.is_action_pressed("walk_right"):
		direction.x += 1

	direction = direction.normalized()

	var move_direction = (
		transform.basis.x * direction.x +
		-transform.basis.z * direction.z
	).normalized()

	position += move_direction * speed * delta


func _on_animate_hand_animation_finished() -> void:
	if Animate.animation == "Shoot":
		Animate.play("Idle")
