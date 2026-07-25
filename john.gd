extends CharacterBody3D
const SPEED = 5.0
const FORWARD_SPEED = 3.0
const JUMP_VELOCITY = 4.5
const DEATH_Y = -10

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if global_position.y < DEATH_Y:
		print("Y:", global_position.y, " On Floor:", is_on_floor())
		get_tree().change_scene_to_file("res://menu.tscn")

	# Constant forward movement
	velocity.z = -FORWARD_SPEED

	# Left / Right movement
	var horizontal = Input.get_axis("ui_left", "ui_right")
	velocity.x = horizontal * SPEED

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	move_and_slide()
