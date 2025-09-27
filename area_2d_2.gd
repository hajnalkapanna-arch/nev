extends Area2D




func _on_body_entered(body: Node2D) -> void:
	body.position=Vector2(0.0,0.0)
	body.eletek-=1
	if body.eletek==-1:
		get_tree().reload_current_scene()
