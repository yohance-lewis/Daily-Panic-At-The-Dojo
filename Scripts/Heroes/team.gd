extends Node2D

class_name Team

@export var color: Color

var heroes: Array[Hero]

func _ready() -> void:
	var heroes_to_be = get_children()
	for hero_to_be in heroes_to_be:
		add_hero(hero_to_be)
		
func add_hero(hero: Hero) -> void:
	heroes.append(hero)
	hero.set_team(self)
