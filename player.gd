extends CharacterBody2D

var gravity = 1000
var flap_strngth = -350

func _physics_process(delta):
	velocity.y += gravity * delta
	
	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = flap_strngth
	
	move_and_slide()
