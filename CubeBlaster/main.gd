extends Node2D

@onready var board = $Board
@onready var score_label = $UI/ScoreLabel
@onready var new_game_button = $UI/NewGameButton

func _ready():
	board.connect("score_updated", _on_score_updated)
	new_game_button.connect("pressed", board.new_game)

func _on_score_updated(new_score):
	score_label.text = "Score: " + str(new_score)
