extends Marker2D
@export var rock_scene: PackedScene
@export var player_node: CharacterBody2D
@onready var timer: Timer = $Timer
@export var spawn_offset_x: float = 600.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position.y = player_node.global_position.y


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	global_position.x = player_node.global_position.x + spawn_offset_x


func _on_timer_timeout() -> void:
	if not Main.isGameStarted:
		return

	var current_time = Time.get_ticks_msec()
	
	var multiplier = 1.0
	if player_node:
		multiplier = player_node.speed_multiplier
	
	var safety_margin = Main.min_spawn_safety_margin / multiplier
	
	if current_time - Main.last_spawn_time_msec > safety_margin:
		if rock_scene:
			spawn_obstacle()
			
		Main.last_spawn_time_msec = current_time
		
		var base_time = randf_range(1.0, 3.0)
		timer.wait_time = max(base_time / multiplier, 0.5) 
		timer.start()
		
	else:
	
		print("Rock zablokowany przez cooldown - czekam chwilę...")
		
		timer.wait_time = 0.1 
		timer.start()


func spawn_obstacle() -> void:
	# Tworzymy instancję przeszkody
	var rock = rock_scene.instantiate()
	
	get_parent().add_child(rock)
	
	rock.global_position = global_position
	
	print("Zespawnowano przeszkodę!")
