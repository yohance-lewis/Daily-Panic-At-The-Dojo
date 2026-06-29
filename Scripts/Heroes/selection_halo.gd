extends Node2D

@export var green: Sprite2D
@export var blue: Sprite2D
@export var red: Sprite2D
@export var hero: Hero

func _ready() -> void:
	Main.INSTANCE.selected_hero_changed.connect(toggle_halo)
	
func toggle_halo(selected_hero: Hero) -> void:
	if hero == selected_hero:
		green.show()
	else:
		green.hide()
