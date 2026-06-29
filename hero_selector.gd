extends Button

@export var selected_hero: Hero

func _on_pressed() -> void:
	Main.INSTANCE.set_selected_hero(selected_hero)
