extends EnemyAttack
class_name EnemyContact

@export var contactDamage: int = 1
@export var hitbox: Area2D

func attack(enemy: CharacterBody2D, player: Node2D):
	if not canAttack(enemy, player):
		return
	
	for body in hitbox.get_overlapping_bodies():
		if body == player:
			player.takeDamage(contactDamage, enemy.global_position)

	cooldownTimer = attackCooldown
