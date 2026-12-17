extends Node
class_name EnemyMovement

@export var fourDirection: bool = false
@export var detectionRange: float = 250.0

@onready var player = get_tree().get_first_node_in_group("player")
@onready var enemy = get_parent()

var direction: Vector2 = Vector2.ZERO
var lastAnim = "down"

func getVelocity(enemy: CharacterBody2D, player: Node2D, delta: float) -> Vector2:
	return Vector2.ZERO

func snapDirection(direction: Vector2) -> Vector2:
	if not fourDirection or direction == Vector2.ZERO:
		return direction

	if abs(direction.x) > abs(direction.y):
		return Vector2(sign(direction.x), 0)

	return Vector2(0, sign(direction.y))

func getAnim(direction: Vector2) -> String:
	if direction == Vector2.ZERO:
		return lastAnim

	var animDirection = ""

	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			animDirection = "right"
		else:
			animDirection = "left"
	elif abs(direction.y) > abs(direction.x):
		if direction.y > 0:
			animDirection = "down"
		else:
			animDirection = "up"

	lastAnim = animDirection
	return animDirection