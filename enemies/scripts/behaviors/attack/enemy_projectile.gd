extends EnemyAttack
class_name EnemyProjectile

@export var bulletScene: PackedScene
@onready var muzzle = enemy.get_node("Muzzle")

func attack(enemy: CharacterBody2D, player: Node2D):
	if not canAttack(enemy, player):
		return
	
	shootBullet(enemy, player)

	cooldownTimer = attackCooldown

func shootBullet(enemy: CharacterBody2D, player: Node2D):
	var direction = (player.global_position - enemy.global_position).normalized()

	var bullet = bulletScene.instantiate()
	bullet.global_position = muzzle.global_position
	bullet.direction = direction
	get_tree().root.add_child(bullet)
