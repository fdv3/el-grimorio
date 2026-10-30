class_name Character
extends Node2D

signal essence_changed
signal humanity_changed
signal learned_spells_changed

@export var character_name: String = ""
@export var is_active: bool = true
@export var starting_money: int = 0
var _essence: int = 0
@export var essence: int:
  get:
    return _essence
  set(value):
    _essence = maxi(value, 0)
    essence_changed.emit()
var _humanity: int = GameConstants.MAX_HUMANITY
@export var humanity: int:
  get:
    return _humanity
  set(value):
    _humanity = clampi(value, 0, GameConstants.MAX_HUMANITY)
    humanity_changed.emit()
var inventory: Inventory = Inventory.new()
var _learned_spells: Array[Spell] = []

func _ready() -> void:
  inventory.money = maxi(starting_money, 0)

func learn_spell(spell: Spell) -> void:
  if spell == null or _learned_spells.has(spell):
    return
  _learned_spells.append(spell)
  learned_spells_changed.emit()

func forget_spell(spell: Spell) -> void:
  if spell == null or not _learned_spells.has(spell):
    return
  _learned_spells.erase(spell)
  learned_spells_changed.emit()

func get_learned_spells() -> Array[Spell]:
  return _learned_spells.duplicate() # Return a copy of the array to prevent from being modified in the destination.

func get_learned_spell_count() -> int:
  return _learned_spells.size()
