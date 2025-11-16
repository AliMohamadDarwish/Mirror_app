extends Area2D

signal cube_clicked(cube)

var color
var grid_position

func _init(c, pos):
	color = c
	grid_position = pos

func _ready():
	get_node("Sprite2D").modulate = color

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		emit_signal("cube_clicked", self)
