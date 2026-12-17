extends CharacterBody2D

var gravity = 1000
var flap_strngth = -350

func _physics_process(delta):
	velocity.y += gravity * delta
	
	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = flap_strngth
	
	var hit = move_and_collide(velocity * delta)
	
	if hit:
		get_parent().end_game()

func _ready():
	$Sprite2D.z_index = 5
	$Sprite2D.visible = true
