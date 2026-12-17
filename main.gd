extends Node2D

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
	
