extends EnemyMovement
class_name EnemyWander

@export var wanderSpeed: float = 50.0
@export var wanderTimeMin: float = 0.8
@export var wanderTimeMax: float = 2.0
@export var chaseChance: float = 0.4
@export var idleChance: float = 0.2

var wanderTimer: float = 0.0
var moveDir: Vector2 = Vector2.ZERO

func getVelocity(enemy: CharacterBody2D, player: Node2D, delta: float) -> Vector2:
	wanderTimer -= delta

	if wanderTimer <= 0.0 or enemy.is_on_wall():
		pickWanderDirection(enemy, player)

	return moveDir * wanderSpeed

func pickWanderDirection(enemy: CharacterBody2D, player: Node2D) -> void:
	wanderTimer = randf_range(wanderTimeMin, wanderTimeMax)
	var roll = randf()

	if roll < idleChance:
		moveDir = Vector2.ZERO

	elif player != null and roll < idleChance + chaseChance \
	and enemy.global_position.distance_to(player.global_position) <= detectionRange:
		var direction = (player.global_position - enemy.global_position).normalized()
		moveDir = snapDirection(direction)

	elif fourDirection:
		moveDir = [Vector2.UP, Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT].pick_random()

	else:
		moveDir = Vector2.from_angle(randf() * TAU)