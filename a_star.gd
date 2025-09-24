extends Node

var start 
var target
var tiles
var costs

func _init(s, t, ti, co):
	start = s
	target = t
	tiles = ti
	costs = co

func A_star_set_variables(s, t, ti, co):
	start = s
	target = t
	tiles = ti
	costs = co

func A_star() -> Dictionary: 
	# Słownik trzymający drzewo/drogi/graf w postaci stan,poprzedni stan
	var tree : Dictionary
	# Kolejka priorytetowa
	var priority_queue : Dictionary
	# Kolejka do kontroli kto już był w kolejce
	var priority_queue_checker : Array
	# Dodanie stanu początkowego do listy do listy
	priority_queue[start] = 0
	priority_queue_checker.push_back(start)
	var current_state = start
	while current_state != target:
		var states = [Vector2i(current_state.x + 1,current_state.y),Vector2i(current_state.x - 1,current_state.y),
					Vector2i(current_state.x,current_state.y + 1),Vector2i(current_state.x,current_state.y - 1)]
		states = states.filter(func(n): return n in tiles)
		for state in states:
			if state not in priority_queue.keys() and state not in priority_queue_checker:
				tree[state] = current_state
				var priority = evaluative_fun_one(tree,current_state) + evaluative_fun_two(current_state)
				priority_queue[state] = priority
				priority_queue_checker.push_back(state)
		priority_queue.erase(current_state)
		current_state = get_state(priority_queue)

	return tree

# Zwraca wartość do stanu początkowego do stanu bieżącego
func evaluative_fun_one(tree,current_state):
	var previous_state = current_state
	var cost_sum = 0
	while previous_state != start:
		cost_sum += costs[previous_state]
		previous_state = tree[previous_state]
	return cost_sum

# Zwraca wartość do przejścia w lini prostej !50 pól
func evaluative_fun_two(current_state):
	#return current_state.distance_to(finish_tile)
	return 0;

# Zwraca z kolejki priorytetowej stan o największym priorytecie (czyli o najmniejszym koszcie)
func get_state(priority_queue):
	var tile_with_lowest_cost = priority_queue.keys()[0]
	for key in priority_queue.keys():
		if priority_queue[key] < priority_queue[tile_with_lowest_cost]:
			tile_with_lowest_cost = key
	return tile_with_lowest_cost
