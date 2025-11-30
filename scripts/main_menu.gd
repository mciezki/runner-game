extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	visible = !Main.isGameStarted


func _on_start_button_pressed() -> void:
	Main.start_game()
