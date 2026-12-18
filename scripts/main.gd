extends Node2D

const TREE_TEXTURE := "res://assets/Tiny Swords (Free Pack)/Terrain/Resources/Wood/Trees/Tree1.png"
const BUSH_TEXTURE := "res://assets/Tiny Swords (Free Pack)/Terrain/Decorations/Bushes/Bushe1.png"
const COBBLESTONE_TEXTURE := preload("res://assets/cobblestone_tile.png")
const COBBLESTONE_TILE_SIZE := 96.0

const PLAZA_POINTS = [
	Vector2(340, 20),
	Vector2(1570, 20),
	Vector2(1640, 170),
	Vector2(1580, 650),
	Vector2(1450, 800),
	Vector2(420, 800),
	Vector2(290, 650),
	Vector2(270, 180),
]


func _ready() -> void:
	texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_add_sprite("res://assets/Tiny Swords (Free Pack)/Buildings/Blue Buildings/Monastery.png", Vector2(960, 230))
	_add_sprite("res://assets/Tiny Swords (Free Pack)/Buildings/Blue Buildings/House1.png", Vector2(470, 240))
	_add_sprite("res://assets/Tiny Swords (Free Pack)/Buildings/Blue Buildings/House2.png", Vector2(1450, 240))
	_add_sprite("res://assets/Tiny Swords (Free Pack)/Buildings/Blue Buildings/House3.png", Vector2(460, 630))
	_add_sprite("res://assets/Tiny Swords (Free Pack)/Buildings/Blue Buildings/House1.png", Vector2(1460, 630))
	_add_sprite("res://assets/Tiny Swords (Free Pack)/Buildings/Blue Buildings/Tower.png", Vector2(800, 900), 0.8)
	_add_sprite("res://assets/Tiny Swords (Free Pack)/Buildings/Blue Buildings/Tower.png", Vector2(1120, 900), 0.8)
	_add_sprite("res://assets/Tiny Swords (Free Pack)/Buildings/Blue Buildings/Archery.png", Vector2(1230, 1010), 0.7)

	_add_sprite(TREE_TEXTURE, Vector2(120, 110), 1.0, Vector2i(192, 256), 1)
	_add_sprite(TREE_TEXTURE, Vector2(100, 400), 1.0, Vector2i(192, 256), 4)
	_add_sprite(TREE_TEXTURE, Vector2(170, 710), 1.0, Vector2i(192, 256), 6)
	_add_sprite(TREE_TEXTURE, Vector2(250, 980), 1.0, Vector2i(192, 256), 2)
	_add_sprite(TREE_TEXTURE, Vector2(1800, 120), 1.0, Vector2i(192, 256), 5)
	_add_sprite(TREE_TEXTURE, Vector2(1810, 430), 1.0, Vector2i(192, 256), 0)
	_add_sprite(TREE_TEXTURE, Vector2(1760, 730), 1.0, Vector2i(192, 256), 3)
	_add_sprite(TREE_TEXTURE, Vector2(1650, 990), 1.0, Vector2i(192, 256), 7)

	_add_sprite(BUSH_TEXTURE, Vector2(350, 470), 1.0, Vector2i(128, 128), 2)
	_add_sprite(BUSH_TEXTURE, Vector2(1550, 460), 1.0, Vector2i(128, 128), 5)
	_add_sprite(BUSH_TEXTURE, Vector2(560, 760), 1.0, Vector2i(128, 128), 0)
	_add_sprite(BUSH_TEXTURE, Vector2(1360, 760), 1.0, Vector2i(128, 128), 6)
	_add_sprite("res://assets/Tiny Swords (Free Pack)/Terrain/Decorations/Rocks/Rock1.png", Vector2(270, 835))
	_add_sprite("res://assets/Tiny Swords (Free Pack)/Terrain/Decorations/Rocks/Rock3.png", Vector2(1600, 835))


func _add_sprite(
	texture_path: String,
	sprite_position: Vector2,
	sprite_scale: float = 1.0,
	frame_size: Vector2i = Vector2i.ZERO,
	frame: int = 0
) -> void:
	var sprite := Sprite2D.new()
	sprite.texture = load(texture_path) as Texture2D
	sprite.position = sprite_position
	sprite.scale = Vector2.ONE * sprite_scale
	sprite.z_index = 0
	if frame_size != Vector2i.ZERO:
		sprite.region_enabled = true
		sprite.region_rect = Rect2(
			Vector2(frame * frame_size.x, 0),
			Vector2(frame_size.x, frame_size.y)
		)
	add_child(sprite)


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, Vector2(1920, 1080)), Color("#608a3c"))
	_draw_grass_details()
	_draw_plaza()
	_draw_training_yard()
	_draw_start_marker()


func _draw_grass_details() -> void:
	for row in range(0, 1080, 52):
		for column in range(0, 1920, 52):
			var pattern := (int(column / 52) * 7 + int(row / 52) * 11) % 5
			if pattern == 0 or pattern == 3:
				var x := column + 11 + pattern * 4
				var y := row + 12 + pattern * 3
				draw_line(
					Vector2(x, y + 3),
					Vector2(x + 2, y - 3),
					Color("#78a652"),
					2.0
				)
				draw_line(
					Vector2(x + 5, y + 4),
					Vector2(x + 7, y - 1),
					Color("#4a7230"),
					2.0
				)


func _draw_plaza() -> void:
	var plaza := PackedVector2Array(PLAZA_POINTS)
	_draw_tiled_polygon(plaza)
	var plaza_outline := PackedVector2Array(PLAZA_POINTS)
	plaza_outline.append(PLAZA_POINTS[0])
	draw_polyline(plaza_outline, Color("#454f3c"), 12.0, true)

	var road := PackedVector2Array([
		Vector2(960, 360),
		Vector2(960, 920),
	])
	draw_polyline(road, Color("#45443d"), 132.0, true)
	_draw_tiled_rectangle(Rect2(902, 360, 116, 560))

	var crossroad := PackedVector2Array([
		Vector2(330, 555),
		Vector2(1590, 555),
	])
	draw_polyline(crossroad, Color("#45443d"), 112.0, true)
	_draw_tiled_rectangle(Rect2(330, 507, 1260, 96))


func _draw_tiled_rectangle(rect: Rect2) -> void:
	_draw_tiled_polygon(PackedVector2Array([
		rect.position,
		Vector2(rect.end.x, rect.position.y),
		rect.end,
		Vector2(rect.position.x, rect.end.y),
	]))


func _draw_tiled_polygon(points: PackedVector2Array) -> void:
	var uvs := PackedVector2Array()
	for point in points:
		uvs.append(point / COBBLESTONE_TILE_SIZE)
	draw_colored_polygon(points, Color.WHITE, uvs, COBBLESTONE_TEXTURE)


func _draw_training_yard() -> void:
	draw_rect(Rect2(560, 922, 800, 300), Color("#594d38"))
	draw_rect(Rect2(578, 940, 764, 280), Color("#8c7449"))

	for row in range(0, 5):
		for column in range(0, 12):
			var x := 598 + column * 62 + (row % 2) * 30
			var y := 950 + row * 48
			draw_line(Vector2(x, y), Vector2(x + 28, y - 4), Color("#a18753"), 3.0)

	draw_line(Vector2(560, 922), Vector2(850, 922), Color("#5b6470"), 22.0)
	draw_line(Vector2(1070, 922), Vector2(1360, 922), Color("#5b6470"), 22.0)
	draw_line(Vector2(560, 922), Vector2(560, 1080), Color("#5b6470"), 22.0)
	draw_line(Vector2(1360, 922), Vector2(1360, 1080), Color("#5b6470"), 22.0)
	draw_line(Vector2(850, 922), Vector2(850, 948), Color("#83909a"), 18.0)
	draw_line(Vector2(1070, 922), Vector2(1070, 948), Color("#83909a"), 18.0)

	draw_circle(Vector2(740, 1010), 30.0, Color("#725a38"))
	draw_circle(Vector2(740, 1010), 21.0, Color("#aa8753"))
	draw_circle(Vector2(740, 1010), 8.0, Color("#684e32"))

	var gate_road := PackedVector2Array([
		Vector2(960, 920),
		Vector2(960, 1080),
	])
	draw_polyline(gate_road, Color("#45443d"), 132.0, true)
	_draw_tiled_rectangle(Rect2(902, 920, 116, 160))


func _draw_start_marker() -> void:
	draw_circle(Vector2(960, 660), 38.0, Color(0.12, 0.17, 0.10, 0.38))
	draw_arc(Vector2(960, 660), 34.0, 0.0, TAU, 48, Color("#e8cb73"), 3.0)
