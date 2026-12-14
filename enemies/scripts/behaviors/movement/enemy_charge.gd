extends EnemyWander
class_name EnemyCharge

@export var chargeWindup = 0.5
@export var chargeMaxTime = 1.2
@export var chargeRecover = 1.5
@export var chargeSpeed = 190.0
@export var alignTolerance = 12.0

@export var windupColor = Color(1.0, 0.45, 0.45)
@export var recoveryColor = Color(0.45, 0.45, 1.0)

var stateTimer = 0.0
var chargeDir = Vector2.ZERO

enum ChargeState
{
	WANDER,
	WINDUP,
	CHARGE,
	RECOVER
}

var chargeState: ChargeState = ChargeState.WANDER

func getVelocity(enemy: CharacterBody2D, player: Node2D, delta: float) -> Vector2:
	match chargeState:
		ChargeState.WANDER:
			return handleWander(delta)
		ChargeState.WINDUP:
			return handleWindup(delta)
		ChargeState.CHARGE:
			return handleCharge(delta)
		ChargeState.RECOVER:
			return handleRecover(delta)
	return Vector2.ZERO

func handleWander(delta):
	enemy.sprite.modulate = Color.WHITE

	checkChargeTrigger()

	return super.getVelocity(get_parent(), get_tree().get_first_node_in_group("player"), delta)

func handleWindup(delta):
	stateTimer -= delta
	
	if stateTimer <= 0.0:
		enemy.sprite.modulate = Color.WHITE

		chargeState = ChargeState.CHARGE
		stateTimer = chargeMaxTime
	return Vector2.ZERO

func checkChargeTrigger():
	if player == null:
		return
	
	var offset = player.global_position - enemy.global_position

	if offset.length() > detectionRange:
		return
	
	if abs(offset.x) <= alignTolerance:
		chargeDir = Vector2(0, sign(offset.y))
	elif abs(offset.y) <= alignTolerance:
		chargeDir = Vector2(sign(offset.x), 0)
	else:
		return
	
	chargeState = ChargeState.WINDUP
	stateTimer = chargeWindup
	enemy.sprite.modulate = windupColor

func handleCharge(delta):
	stateTimer -= delta
	
	if stateTimer <= 0.0 or enemy.is_on_wall():
		chargeState = ChargeState.RECOVER
		stateTimer = chargeRecover
		return Vector2.ZERO
	
	return chargeDir * chargeSpeed

func handleRecover(delta):
	stateTimer -= delta
	
	enemy.sprite.modulate = recoveryColor

	if stateTimer <= 0.0:
		chargeState = ChargeState.WANDER
	return Vector2.ZERO
