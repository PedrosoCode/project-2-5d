extends Node3D

@export var speed: float = 0.5
@export var damage: int = 10
@export var life_time: float = 15.0

var direction: Vector3 = Vector3.FORWARD
var shooter: Node = null

func _ready():
	#body_entered.connect(_on_body_entered)

	await get_tree().create_timer(life_time).timeout
	queue_free()

func _physics_process(delta):
	global_position += direction * speed * delta

func setup(
	p_direction: Vector3,
	p_shooter: Node,
	p_damage: int = 10,
	p_speed: float = 20.0
):
	direction = p_direction.normalized()
	shooter = p_shooter
	damage = p_damage
	speed = p_speed

#func _on_body_entered(body):
	#if body == shooter:
		#return
#
	#if body.has_method("take_damage"):
		#body.take_damage(damage)
#
	#queue_free()
