extends Node2D

class_name MapManager

@export var map_tile_map: TileMapLayer
@export var map: Map
@export var hero_menu: OptionButton
@export var hero_manager: Node2D

var is_mouse_on_ui: bool =  false
var selected_archetype: int
var hero_prefab: PackedScene

func _ready() -> void:
	set_tiles()
	hero_menu.item_selected.connect(on_hero_selected)
	hero_menu.mouse_entered.connect(on_mouse_entered)
	hero_menu.mouse_exited.connect(on_mouse_exited)
	hero_prefab = load(PrefabDatabase.hero_prefab_path)

func set_tiles() -> void:
	for hex in get_all_hexes():
		map_tile_map.set_cell(hex, TileSetManager.BASE_TILES_SOURCE, TileSetManager.COLOR_DICT[TileSetManager.TILE_COLOR.WHITE])
		
func get_all_hexes() -> Array[Vector2i]:
	return map.get_all_hexes()

func on_hero_selected(index: int) -> void:
	selected_archetype = index
	
func on_mouse_entered() -> void:
	is_mouse_on_ui = true
	
func on_mouse_exited() -> void:
	is_mouse_on_ui = false
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click") and not is_mouse_on_ui:
		var mouse_space = get_mouse_space()
		if space_has_hero(mouse_space):
			print("Full!")
		else:
			var new_hero: Hero = hero_prefab.instantiate()
			new_hero.set_up(selected_archetype, map_to_global_position(mouse_space))
			map.spaces_on_map[mouse_space].add_hero(new_hero)
			hero_manager.add_child(new_hero)

func global_to_map_position(in_position: Vector2i) -> Vector2i:
	return map_tile_map.local_to_map(in_position)
	
func map_to_global_position(in_position: Vector2i) -> Vector2i:
	return map_tile_map.map_to_local(in_position)
	
func get_mouse_space() -> Vector2i:
	return global_to_map_position(get_global_mouse_position())

func space_has_hero(space) -> bool:
	return map.spaces_on_map[space].has_hero()
