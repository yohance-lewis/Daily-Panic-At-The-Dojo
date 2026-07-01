extends Resource

class_name Map

var spaces_on_map: Dictionary[Vector2i, SpaceData]
@export var dimensions: Array[int] = [8,8,8]

func _init()-> void:
	spaces_on_map = {}
	var q := dimensions[0]
	var r := dimensions[1]
	var s := dimensions[2]
	var n := r + s - 1
	var num_rows := q
	var row_start := Vector2i.ZERO
	
	for y in n:
		build_row(row_start, num_rows)
		if y < r - 1:
			row_start += HexUtilities.NEIGHBORS[HexUtilities.DIRECTION.SOUTHWEST]
			num_rows += 1
		else:
			row_start += HexUtilities.NEIGHBORS[HexUtilities.DIRECTION.SOUTHEAST]
		if y >= s - 1:
			num_rows -= 1
	#add_all_neighbors()

	
#func create_debug_objects(prefab: PackedScene, parent: Node, tile_map_layer: TileMapLayer) -> void:
	#for hex in tiles_on_map:
		#var prefab_node = prefab.instantiate()
		#prefab_node.position = tile_map_layer.map_to_local(hex)
		#parent.add_child(prefab_node)
			
func build_row(starting_position: Vector2i, length: int) -> void:
	for i in length:
		var new_hex: Vector2i = starting_position + HexUtilities.NEIGHBORS[HexUtilities.DIRECTION.EAST] * i
		spaces_on_map[new_hex]= SpaceData.new(new_hex)
		
		
#func add_all_neighbors() -> void:
	#for hex in tiles_on_map:
		#add_neighbor(hex, tiles_on_map[hex])
#
#func add_neighbor(hex: Vector2i, grid_node: HasNeighbors) -> void:
	#for potential_neighbor in MapManager.INSTANCE.base_tile_map_layer.get_surrounding_cells(hex):
		#if in_map(potential_neighbor):
			#grid_node.add_neighbor(potential_neighbor)
		#
func get_all_hexes() -> Array[Vector2i]:
	return spaces_on_map.keys()
#
#func get_neighbors(hex: Vector2i) -> Array[Vector2i]:
	#return tiles_on_map[hex].get_neighbors()
			#
#func get_node(in_position: Vector2i) -> HasNeighbors:
	#return tiles_on_map[in_position]
	#
#func get_all_nodes() ->Array[HasNeighbors]:
	#var node_list: Array[HasNeighbors] = []
	#for hex in get_all_hexes():
		#node_list.append(get_node(hex))
		#
	#return node_list
#
#func in_map(hex: Vector2i) -> bool:
	#return hex in tiles_on_maps
