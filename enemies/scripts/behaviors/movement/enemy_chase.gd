extends EnemyMovement
class_name EnemyChase

@export var chaseSpeed: float = 50.0

func getVelocity(enemy: CharacterBody2D, player: Node2D, delta: float) -> Vector2:
	var distance = enemy.global_position.distance_to(player.global_position)

	if player == null and distance <= detectionRange:
		return Vector2.ZERO
	
	var direction = (player.global_position - enemy.global_position).normalized()
	return snapDirection(direction) * chaseSpeed
