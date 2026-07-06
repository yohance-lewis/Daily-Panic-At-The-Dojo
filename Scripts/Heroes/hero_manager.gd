extends Node2D

class_name HeroManager

@export var placement_mode: bool = true
@export var hero_menu: OptionButton
@export var team_menu: OptionButton
@export var current_team: Team
var map: Map
var is_mouse_on_ui: bool =  false
var selected_archetype: int
var hero_prefab: PackedScene

static var _singleton: HeroManager = null
static var INSTANCE: HeroManager:
	get:
		return _singleton
		
func _init() -> void:
	if INSTANCE == null:
		_singleton = self
		
func _ready() -> void:
	map = MapManager.INSTANCE.map
	hero_menu.item_selected.connect(on_hero_selected)
	team_menu.item_selected.connect(on_team_selected)
	hero_menu.mouse_entered.connect(on_mouse_entered)
	hero_menu.mouse_exited.connect(on_mouse_exited)
	team_menu.mouse_entered.connect(on_mouse_entered)
	team_menu.mouse_exited.connect(on_mouse_exited)
	hero_prefab = load(PrefabDatabase.hero_prefab_path)
	
	if not placement_mode:
		hero_menu.hide()
		team_menu.hide()
	
func on_hero_selected(index: int) -> void:
	selected_archetype = index

func on_team_selected(index: int) -> void:
	current_team = Main.INSTANCE.teams[index]
	
func on_mouse_entered() -> void:
	is_mouse_on_ui = true
	print("ho")
	
func on_mouse_exited() -> void:
	is_mouse_on_ui = false
	print("hey")

func _input(event: InputEvent) -> void:
	if not placement_mode:
		return
		
	if event.is_action_pressed("click") and not is_mouse_on_ui:
		var mouse_space = MapManager.INSTANCE.mouse_space
		if not map.is_space_on_map(mouse_space) or map.space_has_hero(mouse_space):
			print("Full!")
		else:
			var new_hero: Hero = hero_prefab.instantiate()
			new_hero.set_up(selected_archetype, get_global_mouse_position())
			current_team.add_hero(new_hero)
			current_team.add_child(new_hero)
