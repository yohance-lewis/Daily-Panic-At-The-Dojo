extends Resource

class_name SpaceData

var space_position: Vector2i
var hero_in_space: Hero

func has_hero() -> bool:
	return hero_in_space != null
	
func add_hero(hero: Hero) -> void:
	hero_in_space = hero
	
func remove_hero() -> void:
	hero_in_space = null

func _init(position: Vector2i) -> void:
	space_position = position
