
extends CharacterBody2D
class_name Enemy

@export var health: int = 3

@onready var sprite = $Sprite2D

@onready var movement = $Movement
@onready var attack = $Attack
@onready var defense = $Defense
@onready var hitbox: Area2D = $Hitbox

@onready var player = get_tree().get_first_node_in_group("player")
@onready var enemy = self

var invincible: bool = false

var knockbackVelocity = Vector2.ZERO

enum STATES
{
	BEHAVIOR,
	FLEE,
	DIE
}

var state = STATES.BEHAVIOR

func _physics_process(delta):
	if not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player")

	match state:
		STATES.BEHAVIOR:
			velocity = movement.getVelocity(self, player, delta)
		STATES.FLEE:
			velocity = defense.handleFlee(self, player, delta)

	velocity += knockbackVelocity

	move_and_slide()

	knockbackVelocity = knockbackVelocity.move_toward(Vector2.ZERO, defense.knockbackFriction * delta)

func takeDamage(amount, fromDirection: Vector2):
	state = STATES.FLEE

	if !invincible:
		health -= amount
		flicker(4)

		if fromDirection != Vector2.ZERO:
			var knockbackDirection = (global_position - fromDirection).normalized()
			knockbackVelocity = defense.getKnockback(knockbackDirection)
	if health <= 0:
		die()

func flicker(amt):
	invincible = true

	var tween = create_tween().set_loops(amt)
	tween.tween_property($Sprite2D, "modulate:a", 0.2, 0.05)
	tween.tween_property($Sprite2D, "modulate:a", 1.0, 0.05)

	tween.connect("finished", Callable(self, "_on_flicker_finished"))

func _on_flicker_finished():
	invincible = false

func die():
	if get_parent() is Room:
		get_parent().enemyCount -= 1

	queue_free()
