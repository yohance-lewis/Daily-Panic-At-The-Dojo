extends Node2D

var hero_menu: OptionButton
var is_mouse_on_ui: bool =  false
var selected_archetype: int
var hero_prefab: PackedScene



func _ready() -> void:
	hero_menu = $CanvasLayer/HeroSelectionMenu
	hero_menu.item_selected.connect(on_hero_selected)
	hero_menu.mouse_entered.connect(on_mouse_entered)
	hero_menu.mouse_exited.connect(on_mouse_exited)
	hero_prefab = load(PrefabDatabase.hero_prefab_path)
	
func on_hero_selected(index: int) -> void:
	selected_archetype = index
	
func on_mouse_entered() -> void:
	is_mouse_on_ui = true
	
func on_mouse_exited() -> void:
	is_mouse_on_ui = false
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click") and not is_mouse_on_ui:
		var new_hero: Hero = hero_prefab.instantiate()
		new_hero.set_up(selected_archetype, get_local_mouse_position())
		$Heroes.add_child(new_hero)
