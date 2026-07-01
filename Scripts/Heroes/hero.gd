extends Node

class_name Hero

@export var hero_sprite: AnimatedSprite2D

@export var archetype: ArchetypeDatabase.Archetypes
	
func _ready() -> void:
	hero_sprite.sprite_frames = load(ArchetypeDatabase.archetype_sprite_frames[archetype])

func set_up(archetype: ArchetypeDatabase.Archetypes, position: Vector2i) -> void:
	self.archetype = archetype
	self.position = position
	
