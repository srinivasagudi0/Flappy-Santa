extends Node2D


var score = 0
var score_label = Label.new()
var game_over = false

func create_icicle(x, y, flipped = false):
	var body = StaticBody2D.new()
	body.position = Vector2(x, y )
	add_child(body)
	
	var sprite = Sprite2D.new()
	sprite.textutre = preload("res://icicle.png")
	
	
	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	
	shape.size = Vector2(80, 400)
	collision.shape = shape
	body.add_child(collision)
	
func create_pair(x, y):
	create_icicle(x, y - 310, false)
	create_icicle(x, y + 310, true)
	
func _ready():
	create_pair(700, 300)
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
			score_label.text = "Score: " + str(score)
			zone.set_deferred("monitoring", false)
	)
