extends EnemyMovement
class_name EnemyChase

@export var chaseSpeed: float = 50.0


@export_group ("Pause")

@export var pause: bool = false
@export var pauseDuration: float = 1.0
@export var chaseDuration: float = 2.0

var pauseTimer: float = 0.0
var isPaused: bool = false

func _ready():
	if pause:
		isPaused = true
		pauseTimer = pauseDuration

func getVelocity(enemy: CharacterBody2D, player: Node2D, delta: float) -> Vector2:
	var distance = enemy.global_position.distance_to(player.global_position)

	if player == null and distance <= detectionRange:
		return Vector2.ZERO
	
	var direction = (player.global_position - enemy.global_position).normalized()

	if pause:
		pauseTimer -= delta

		if pauseTimer <= 0.0:
			isPaused = not isPaused

			if isPaused:
				pauseTimer = pauseDuration
			else:
				pauseTimer = chaseDuration

		if isPaused:
			return Vector2.ZERO

	return snapDirection(direction) * chaseSpeed
