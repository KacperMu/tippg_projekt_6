extends Node2D

var LCD = load("res://lcg.gd").new()
@onready var tile_map_layer = $TileMapLayer

var step_sum = 0 
var game_speed = 0.5
var tile_cost_arr: Dictionary
var start_tile: Vector2i = Vector2i(24,24)
var finish_tile: Vector2i = Vector2i(0,0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	LCD.set_terrain(tile_map_layer)
	LCD.generate_terrain()
	
	assigning_a_transition_cost()
	
	var a_star = load("res://a_star.gd")
	var a_star_instance = a_star.new(start_tile, finish_tile, tile_map_layer.get_used_cells(), tile_cost_arr)
	draw_shortest_path(a_star_instance.start,a_star_instance.A_star())

func draw_shortest_path(start,finished_tree):
	var current_state = finish_tile
	while current_state != start:
		tile_map_layer.set_cell(current_state,2, Vector2i(0,2))
		current_state = finished_tree[current_state]
	tile_map_layer.set_cell(start,2, Vector2i(0,2))
	
func assigning_a_transition_cost():
	for tile in tile_map_layer.get_used_cells():
		match tile_map_layer.get_cell_atlas_coords(tile):
			Vector2i(3, 0): # brazowy
				tile_cost_arr[tile] = 0.5
			Vector2i(0, 0): # zółty
				tile_cost_arr[tile] = 1.0
			Vector2i(2, 2): # zielony
				tile_cost_arr[tile] = 2.0
			Vector2i(1, 1): # czerwony
				tile_cost_arr[tile] = 3.0
			Vector2i(0, 1): # niebieski
				tile_cost_arr[tile] = 10.0
			Vector2i(1, 0): # czarny
				tile_cost_arr[tile] = 0.1
			Vector2i(3, 3): # szary
				tile_cost_arr[tile] = 0.1
				var neigbours = [Vector2i(tile.x + 1,tile.y),Vector2i(tile.x - 1,tile.y),
				Vector2i(tile.x,tile.y + 1),Vector2i(tile.x,tile.y - 1)]
				for neigbour in neigbours:
					if neigbour in tile_map_layer.get_used_cells():
						match tile_map_layer.get_cell_atlas_coords(neigbour):
							Vector2i(3, 0): # brazowy
								tile_cost_arr[tile] += 0.5/5.0
							Vector2i(0, 0): # zółty
								tile_cost_arr[tile] += 1.0/5.0
							Vector2i(2, 2): # zielony
								tile_cost_arr[tile] += 2.0/5.0
							Vector2i(1, 1): # czerwony
								tile_cost_arr[tile] += 3.0/5.0
							Vector2i(0, 1): # niebieski
								tile_cost_arr[tile] += 1.0/5.0
							Vector2i(1, 0): # czarny
								tile_cost_arr[tile] += 0.1/5.0
							Vector2i(3, 3): # szary
								tile_cost_arr[tile] += 0
	pass
