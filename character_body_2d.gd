extends CharacterBody2D

@export var eletek=3


const SPEED = 300.0
const JUMP_VELOCITY = -450.0


func _physics_process(delta: float) -> void:
	if eletek==0:
		$CanvasLayer/RichTextLabel2.visible=true
	$CanvasLayer/TextureRect.size.x=eletek*32
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = 0
	print(position)
	move_and_slide()
	if Input.is_action_just_pressed("r"):
		if eletek >0:
			eletek-=1
			position=Vector2(0.0,0.0)
		
