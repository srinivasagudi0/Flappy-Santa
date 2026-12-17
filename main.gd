extends Node2D


var score = 0
var score_label = Label.new()
var game_over = false

var obstacles = []
var speed = 200
var spawn_timer = 0.0

func _physics_process(delta):
	if game_over:
		if Input.is_action_just_pressed("ui_accept"):
			get_tree().reload_current_scene()
		return

	for obstacle in obstacles.duplicate():
		obstacle.position.x -= speed * delta

		if obstacle.position.x < -100:
			obstacles.erase(obstacle)
			obstacle.queue_free()

	spawn_timer += delta

	if spawn_timer >= 2.0:
		create_pair(1200, randf_range(200, 440))
		spawn_timer = 0.0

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
	
	var image = sprite.texture.get_image()
	
	var bitmap = BitMap.new()
	bitmap.create_from_image_alpha(image, 0.5)
	
	var polygons = bitmap.opaque_to_polygons(
		Rect2i(Vector2i.ZERO, image.get_size()), 2.0
	)
	
	for polygon in polygons:
		if polygon.size() < 3:
			continue

		var collision = CollisionPolygon2D.new()
		var points = PackedVector2Array()

		for point in polygon:
			var adjusted_point = point - sprite.texture.get_size() / 2
			adjusted_point *= sprite.scale

			if flipped:
				adjusted_point.y *= -1

			points.append(adjusted_point)

		collision.polygon = points
		body.add_child(collision)
	
func create_pair(x, y):
	create_icicle(x, y - 285, false)
	create_icicle(x, y + 285, true)
	var zone = Area2D.new()
	zone.position = Vector2(x, y)

	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()

	shape.size = Vector2(10, 170)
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
	RenderingServer.set_default_clear_color(
		Color("#102447")
	)
	position = Vector2.ZERO
	create_barrier(0)
	create_barrier(get_viewport_rect().size.y)
	
func end_game():
	game_over = true
	$Player.set_physics_process(false)
	
	score_label.text = "GAME OVER\n"
	score_label.text += "Score "+ str(score)
	score_label.text += "\nPress SPACE to restart"

func create_barrier(y):
	var width = get_viewport_rect().size.x
	var body = StaticBody2D.new()
	body.position = Vector2(width / 2, y)
	add_child(body)

	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	shape.size = Vector2(width, 40)
	collision.shape = shape
	body.add_child(collision)
	
	var ground = ColorRect.new()
	ground.size = Vector2(width, 40)
	ground.position = Vector2(-width/ 2, -20)
	ground.color = Color("#BDEAFF")
	body.add_child(ground)
