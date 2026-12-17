extends Node2D


var score = 0
var score_label = Label.new()
var game_over = false

var obstacles = []
var speed = 200
var spawn_timer = 0.0

func create_icicle(x, y, flipped = false):
	var body = StaticBody2D.new()
	body.position = Vector2(x, y )
	add_child(body)
	
	var sprite = Sprite2D.new()
	sprite.texture = preload("res://icicle.png")
	sprite.scale = Vector2(80, 400) / sprite.texture.get_size()
	sprite.flip_v = flipped
	body.add_child(sprite)
	obstacles.append(body)
	
	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	
	shape.size = Vector2(80, 400)
	collision.shape = shape
	body.add_child(collision)
	
func create_pair(x, y):
	create_icicle(x, y - 310, false)
	create_icicle(x, y + 310, true)
	var zone = Area2D.new()
	zone.position = Vector2(x, y)

	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()

	shape.size = Vector2(10, 220)
	collision.shape = shape

	zone.add_child(collision)
	add_child(zone)
	obstacles.append(zone)

	zone.body_entered.connect(func(body):
		if body == $Player and not game_over:
			score += 1
			speed = min(speed + 10, 400)
			score_label.text = "Score: " + str(score)
			zone.set_deferred("monitoring", false)
	)
	
func _ready():
	create_pair(700, 300)
	score_label.position = Vector2(30, 30)
	score_label.text = "Score: 0"
	score_label.add_theme_font_size_override("font_size", 36)
	score_label.z_index = 10
	add_child(score_label)
	
