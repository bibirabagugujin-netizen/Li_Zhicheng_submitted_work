extends Area3D

signal player_enter
signal player_exit



func _on_body_entered(body: Node3D) -> void:
	if body is Player:
		player_enter.emit()



func _on_body_exited(body: Node3D) -> void:
	if body is Player:
		player_exit.emit() 
