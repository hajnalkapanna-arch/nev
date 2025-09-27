extends Area2D
var allapot=true
var zona=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	allapot = true
	$AnimatedSprite2D.frame=0
	allapot=false
	$StaticBody2D.visible=false
	$StaticBody2D/CollisionShape2D.disabled=true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("e") and zona:
		if allapot:
			$AnimatedSprite2D.frame=0
			allapot=false
			$StaticBody2D.visible=false
			$StaticBody2D/CollisionShape2D.disabled=true
		else:
			$AnimatedSprite2D.frame=1
			allapot=true
			$StaticBody2D.visible=true
			$StaticBody2D/CollisionShape2D.disabled=false


func _on_body_exited(body: Node2D) -> void:
	zona=false


func _on_body_entered(body: Node2D) -> void:
	zona=true
