extends Node
class_name EnemyAttack

@export var attackRange: float = 100.0
@export var attackCooldown: float = 0.4

@onready var player = get_tree().get_first_node_in_group("player")
@onready var enemy = get_parent()

var cooldownTimer: float = 0.0

func _process(delta):
	updateAttack(enemy, player, delta)

	if cooldownTimer > 0.0:
		cooldownTimer -= delta

func updateAttack(enemy: CharacterBody2D, player: Node2D, delta: float) -> void:
	if cooldownTimer > 0.0:
		cooldownTimer -= delta
	else:
		attack(enemy, player)

func canAttack(enemy: CharacterBody2D, player: Node2D) -> bool:
	if cooldownTimer > 0.0:
		return false

	if player == null:
		return false

	return enemy.global_position.distance_to(player.global_position) <= attackRange

func attack(enemy: CharacterBody2D, player: Node2D) -> void:
	if cooldownTimer <= 0.0:
		cooldownTimer = attackCooldown
