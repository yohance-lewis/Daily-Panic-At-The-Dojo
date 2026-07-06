extends Node2D

class_name Main

static var _singleton: Main = null
static var INSTANCE: Main:
	get:
		return _singleton

@export var selected_hero: Hero
@export var teams: Array[Team]

signal selected_hero_changed

func _init() -> void:
	if INSTANCE == null:
		_singleton = self
		
func set_selected_hero(selected_hero: Hero) ->void:
	self.selected_hero = selected_hero
	selected_hero_changed.emit(selected_hero)
