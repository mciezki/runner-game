extends Node
const GAME_SAVE_PATH := "user://game.save"

var last_spawn_time_msec: int = 0
var min_spawn_safety_margin: int = 800

static var isGameStarted := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func start_game() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene();
	isGameStarted = true
	
func finish_game() -> void:
	isGameStarted = false
	get_tree().paused = true
	
