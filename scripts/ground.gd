
extends TileMapLayer
@export var player_node: CharacterBody2D

var segment_length: int = 0


func _ready() -> void:
	var used_bounds: Rect2i = get_used_rect()
	
	if not tile_set:
		push_error("No tileset")
		return
	
	var cell_size: Vector2i = tile_set.tile_size
	
	segment_length = used_bounds.size.x * cell_size.x
	
	if segment_length == 0:
		push_warning("TileMapa 'ground' jest pusta. Długość segmentu to 0.")
	else:
		print("Długość segmentu 'ground' obliczona na: ", segment_length, " pikseli.")
	
#	_________________________________________
	
func _process(_delta: float) -> void:
	
	@warning_ignore("integer_division")
	if  player_node.global_position.x > (position.x + segment_length / 2):
		@warning_ignore("integer_division")
		position.x += segment_length / 2
