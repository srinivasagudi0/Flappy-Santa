extends Node2D

func create_icicle(x, y):
	var body = StaticBody2D.new()
	body.position = Vector2(x, y )
	add_child(body)
	
	var rectangle = ColorRect.new()
	rectangle.size = Vector2(80, 400)
	rectangle.position = Vector2(-40, -200)
	rectangle.color = Color.SKY_BLUE
	body.add_child(rectangle)
	
	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	
	shape.size = Vector2(80, 400)
	collision.shape = shape
	
