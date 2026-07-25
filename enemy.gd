extends CharacterBody3D


@export var SPEED = 3
@export var turns_around_at_edges :=true
@export var direction : = Vector3(-1,0,0)
var turning := false

func _physics_process(delta: float) -> void:
	# Add the gravity.
	velocity.x = SPEED * direction.x
	velocity.z = SPEED * direction.z
	if not is_on_floor():
		velocity += get_gravity() * delta
	#if is_on_floor():
		#$AnimationPlayer.play("blob")


	move_and_slide()
	
	if is_on_wall() and not turning: #if any wall its turn oposit
		turn_around()
		
	if not $RayCast3D.is_colliding() and is_on_floor() and not turning and turns_around_at_edges: #if any cliff enemy doesnt fall
		turn_around()
		
		
func turn_around():
	turning = true
	var dir = direction
	direction = Vector3.ZERO
	var turn_tween = create_tween()
	turn_tween.tween_property(self, "rotation_degrees", Vector3(0,180,0),0.6).as_relative()
	await get_tree().create_timer(0.6).timeout
	direction.x = dir.x * -1
	direction.z = dir.z * -1
	turning =false


func _on_side_checker_body_entered(body: Node3D) -> void:
	SoundManager.play_enemy_sound()
	#await get_tree().create_timer(0.6).timeout
	get_tree().change_scene_to_file("res://menu_gameover.tscn")


func _on_top_checker_body_entered(body: Node3D) -> void:
	$AnimationPlayer.play("squash")
	$AudioStreamPlayer3D.play()
	body.bounce()
	$SideChecker.set_collision_mask_value(1, false)
	$TopChecker.set_collision_mask_value(1, false)
	direction = Vector3.ZERO
	SPEED = 0
	await get_tree().create_timer(1.0).timeout
	queue_free()
	
	
	
	
	
	
	
	
	
	
