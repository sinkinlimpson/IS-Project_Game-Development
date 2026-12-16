extends EnemyDefense
class_name EnemyFlee

func handleFlee(enemy: CharacterBody2D, player: Node2D, delta: float) -> Vector2:
	if player != null:
		var direction = (enemy.global_position - player.global_position).normalized()
		return (direction * enemy.movement.chaseSpeed)
	return Vector2.ZERO
