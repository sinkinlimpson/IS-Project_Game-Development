extends Node
class_name EnemyDefense

@export var knockbackStrength = 180.0
var knockbackFriction = 500.0

@onready var player = get_tree().get_first_node_in_group("player")
@onready var enemy = get_parent()

func getKnockback(direction: Vector2):
	return direction * knockbackStrength