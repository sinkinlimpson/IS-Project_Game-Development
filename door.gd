extends Area2D

var locked = false

func _process(delta):
	if locked:
		$CollisionShape2D.disabled = true

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
	else:
		print("hi")
	var target = findClosestDoor()

	var bx = 0
	var by = 0

	match body.FACING:
		"up":
			by = -200
		"down":
			by = 200
		"left":
			bx = -200
		"right":
			bx = 200

	if target:
		body.global_position = target.global_position + Vector2(bx, by)

		target.get_parent().dealWithEnter()

func findClosestDoor():
	var closestDoor: Area2D = null
	var minDistance: float = INF
	
	for child in get_tree().get_nodes_in_group("door"):
		if child is Area2D:
			if child == self:
				continue
			
			var distance = global_position.distance_to(child.global_position)
			if distance < minDistance:
				minDistance = distance
				closestDoor = child
	return closestDoor
