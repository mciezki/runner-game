extends Marker2D
@export var meteor_scene: PackedScene
@export var player_node: CharacterBody2D
@export var spawn_offset_x: float = 600.0
@export var meteor_speed: int = 200
@export var meteor_y: float = 450
@onready var meteor_timer: Timer = $MeteorTimer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position.y = meteor_y


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	global_position.x = player_node.global_position.x + spawn_offset_x



func spawn_obstacle() -> void:
	var meteor = meteor_scene.instantiate()
	
	meteor.rotation = PI
	meteor.linear_velocity = Vector2.LEFT * meteor_speed
	
	get_parent().add_child(meteor)
	
	meteor.global_position = global_position
	
	print("Stworzono meteor!")


func _on_meteor_timer_timeout() -> void:
	if not Main.isGameStarted:
		return
		
	var current_time = Time.get_ticks_msec()
	
	var multiplier = 1.0
	if player_node:
		multiplier = player_node.speed_multiplier
	
	var safety_margin = Main.min_spawn_safety_margin / multiplier
	
	if current_time - Main.last_spawn_time_msec > safety_margin:
		if meteor_scene:
			spawn_obstacle()
			
		Main.last_spawn_time_msec = current_time
		
		var base_time = randf_range(4.0, 10.0)
		meteor_timer.wait_time = max(base_time / multiplier, 2.0) 
		meteor_timer.start()
		
	else:
	
		print("Rock zablokowany przez cooldown - czekam chwilę...")
		
		meteor_timer.wait_time = 0.1 
		meteor_timer.start()
