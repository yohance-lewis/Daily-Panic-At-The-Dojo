extends Node

class_name Hero

@export var hero_sprite: AnimatedSprite2D
@export var archetype: ArchetypeDatabase.Archetypes
var space: Vector2i
var team: Team

func _ready() -> void:
	hero_sprite.sprite_frames = load(ArchetypeDatabase.archetype_sprite_frames[archetype])
	space = MapManager.INSTANCE.global_to_map_position(self.position)
	self.position = MapManager.INSTANCE.center_space(self.position)
	SignalManager.hero_created.emit(self, space)
	
func set_up(archetype: ArchetypeDatabase.Archetypes, position: Vector2i) -> void:
	self.archetype = archetype
	self.position = position
	
func set_team(team: Team) -> void:
	hero_sprite.material.set_shader_parameter("clr", team.color)
	self.team = team
