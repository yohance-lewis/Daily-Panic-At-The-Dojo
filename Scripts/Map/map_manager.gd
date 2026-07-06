extends Node2D

class_name MapManager

@export var map_tile_map: TileMapLayer
@export var dimensions: Array[int] = [8,8,8]

@onready var map: Map = Map.new()
signal mouse_space_changed

var mouse_space: Vector2i = Vector2i.ZERO

static var _singleton: MapManager = null
static var INSTANCE: MapManager:
	get:
		return _singleton
		
func _init() -> void:
	if INSTANCE == null:
		_singleton = self
		
func _ready() -> void:
	map.setup(dimensions)
	set_tiles()
	
func _process(delta: float) -> void:
	var new_mouse_space = global_to_map_position(get_global_mouse_position())
	if new_mouse_space != mouse_space:
		mouse_space = new_mouse_space
		mouse_space_changed.emit(mouse_space)
func set_tiles() -> void:
	for hex in get_all_hexes():
		map_tile_map.set_cell(hex, TileSetManager.BASE_TILES_SOURCE, TileSetManager.COLOR_DICT[TileSetManager.TILE_COLOR.WHITE])
		
func get_all_hexes() -> Array[Vector2i]:
	return map.get_all_hexes()

func global_to_map_position(in_position: Vector2i) -> Vector2i:
	return map_tile_map.local_to_map(in_position)
	
func map_to_global_position(in_position: Vector2i) -> Vector2i:
	return map_tile_map.map_to_local(in_position)

func center_space(in_position: Vector2i) ->Vector2i:
	return map_to_global_position(global_to_map_position(in_position))
		
func get_mouse_space() -> Vector2i:
	return global_to_map_position(get_global_mouse_position())

func space_has_hero(space) -> bool:
	return map.spaces_on_map[space].has_hero()

func space_on_map(space) -> bool:
	return map.space_on_map(space)
