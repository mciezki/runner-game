extends CanvasLayer

@export var player_node: CharacterBody2D
@export var score_label: Label

func _process(_delta: float) -> void:
	visible = Main.isGameStarted
	
	if player_node:
		score_label.text = "Score:\n%d" % (player_node.position.x / 10)
