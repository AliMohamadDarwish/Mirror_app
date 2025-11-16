extends Node2D

signal score_updated(new_score)

const Cube = preload("res://cube.tscn")
const BlastParticles = preload("res://blast_particles.tscn")

var width = 10
var height = 10
var cell_size = 64
var grid = []
var score = 0

var colors = [
	Color.red,
	Color.green,
	Color.blue,
	Color.yellow,
	Color.purple
]

func _ready():
	generate_board()

func new_game():
	score = 0
	emit_signal("score_updated", score)
	for x in range(width):
		for y in range(height):
			if grid[x][y]:
				grid[x][y].queue_free()
				grid[x][y] = null
	generate_board()

func generate_board():
	grid.resize(width)
	for x in range(width):
		grid[x] = []
		grid[x].resize(height)
		for y in range(height):
			var color = colors[randi() % colors.size()]
			var cube = Cube.instantiate()
			var grid_pos = Vector2(x,y)
			cube.position = Vector2(x * cell_size, y * cell_size)
			cube._init(color, grid_pos)
			grid[x][y] = cube
			add_child(cube)
			cube.connect("cube_clicked", _on_cube_clicked)

func _on_cube_clicked(cube):
	var matches = find_matches(cube)
	if matches.size() > 1:
		score += matches.size() * matches.size()
		emit_signal("score_updated", score)
		for match in matches:
			var cube_to_remove = grid[match.x][match.y]
			if cube_to_remove:
				var particles = BlastParticles.instantiate()
				particles.position = cube_to_remove.position
				particles.modulate = cube_to_remove.color
				add_child(particles)
				cube_to_remove.queue_free()
				grid[match.x][match.y] = null

func find_matches(cube):
	var target_color = cube.color
	var to_visit = [cube.grid_position]
	var visited = []
	var matches = []

	while !to_visit.is_empty():
		var current_pos = to_visit.pop_front()
		if current_pos in visited:
			continue

		visited.append(current_pos)

		if current_pos.x < 0 or current_pos.x >= width or current_pos.y < 0 or current_pos.y >= height:
			continue

		var current_cube = grid[current_pos.x][current_pos.y]
		if current_cube and current_cube.color == target_color:
			matches.append(current_pos)
			to_visit.append(current_pos + Vector2.UP)
			to_visit.append(current_pos + Vector2.DOWN)
			to_visit.append(current_pos + Vector2.LEFT)
			to_visit.append(current_pos + Vector2.RIGHT)

	return matches
