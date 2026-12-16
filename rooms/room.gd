extends Node2D
class_name Room

@export var hasNorth: bool = false
@export var hasSouth: bool = false
@export var hasEast: bool = false
@export var hasWest: bool = false

@export var door: PackedScene = preload("res://door.tscn")
@export var debug_visuals: bool = true

@export var hasEnemies: bool = false
@export var enemyCount: int = 0

@export var beenEntered: bool = false
var alreadyEntered: bool = false

var doorCoordinates = {
	"north": Vector2(0, -64),
	"south": Vector2(0, 80),
	"east": Vector2(104, 8),
	"west": Vector2(-104, 8)
}

func _ready():
	for child in get_children():
		if child.scene_file_path == "res://enemy_spawner.tscn":
			hasEnemies = true
			enemyCount += 1
		for c in child.get_children():
			if c.scene_file_path == "res://enemy_spawner.tscn":
				hasEnemies = true
				enemyCount += 1

	if not door:
		return

	if hasNorth:
		spawnDoor("north", doorCoordinates["north"], 0.0)
	if hasSouth:
		spawnDoor("south", doorCoordinates["south"], PI)
	if hasEast:
		spawnDoor("east", doorCoordinates["east"], PI/2)
	if hasWest:
		spawnDoor("west", doorCoordinates["west"], -PI/2)

func spawnEnemies():
	if hasEnemies:
		for child in get_children():
			if child.scene_file_path == "res://enemy_spawner.tscn":
				child.spawnEnemies()
			for c in child.get_children():
				if c.scene_file_path == "res://enemy_spawner.tscn":
					c.spawnEnemies()

func enemyDied():
	enemyCount -= 1
	if enemyCount <= 0:
		unlockDoors()

func spawnDoor(dir_name: String, pos: Vector2, rot: float):
	var doorInstance = door.instantiate()
	doorInstance.position = pos
	doorInstance.rotation = rot
	add_child(doorInstance)

func lockDoors():
	for child in get_children():
		if child.is_in_group("door"):
			child.locked = true

func unlockDoors():
	for child in get_children():
		if child.is_in_group("door"):
			child.locked = false

func dealWithEnter():
	if not alreadyEntered:
		if hasEnemies:
			alreadyEntered = true
			spawnEnemies()
			lockDoors()

func _process(delta):
	if beenEntered:
		dealWithEnter()
