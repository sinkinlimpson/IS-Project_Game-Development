extends EnemyDefense
class_name EnemyFlee

func handleFlee(enemy: CharacterBody2D, player: Node2D, delta: float) -> void:
	if player != null:
		var direction = (enemy.global_position - player.global_position).normalized()
		enemy.velocity = direction * enemy.movement.wanderSpeed