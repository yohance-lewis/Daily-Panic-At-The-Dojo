class_name ArchetypeDatabase

enum Archetypes {FLAMETONGUE, WARDANCER}

static var archetype_sprite_frames: Dictionary[Archetypes, String] ={
	Archetypes.FLAMETONGUE: "res://Resources/SpriteFrames/flametongue_sprite_frames.tres",
	Archetypes.WARDANCER: "res://Resources/SpriteFrames/wardancer_sprite_frames.tres"
}

static var archetype_strings: Dictionary[Archetypes, String] ={
	Archetypes.FLAMETONGUE: "Flametongue",
	Archetypes.WARDANCER: "Wardancer"
}
