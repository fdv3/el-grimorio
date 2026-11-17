class_name Character
extends Node

signal essence_changed
signal humanity_changed
signal learned_spells_changed

@export var character_name: String = ""
@export var starting_money: int = 0
@export var starting_spells: Array[Spell] = []
var _essence: int = 0
@export var essence: int:
  get:
    return _essence
  set(value):
    var new_essence: int = maxi(value, 0)
    if new_essence == _essence:
      return
    _essence = new_essence
    essence_changed.emit()
var _humanity: int = GameConstants.MAX_HUMANITY
@export var humanity: int:
  get:
    return _humanity
  set(value):
    var new_humanity: int = clampi(value, 0, GameConstants.MAX_HUMANITY)
    if new_humanity == _humanity:
      return
    _humanity = new_humanity
    humanity_changed.emit()
var inventory: Inventory = Inventory.new()
var _learned_spells: Array[Spell] = []
## Facts the character has found out, from GameConstants.FACTS.
var _known_facts: Array[String] = []

func _ready() -> void:
  inventory.money = starting_money
  for spell in starting_spells:
    learn_spell(spell)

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
  return _learned_spells.duplicate() # Returns a copy so callers cannot modify the internal list.

func get_learned_spell_count() -> int:
  return _learned_spells.size()

## Spends [param amount] only if there is enough. Returns whether it was spent.
func spend_essence(amount: int) -> bool:
  if amount > essence:
    return false
  essence -= amount
  return true

func learn_fact(fact: String) -> void:
  _check_fact(fact)
  if not _known_facts.has(fact):
    _known_facts.append(fact)

func knows(fact: String) -> bool:
  _check_fact(fact)
  return _known_facts.has(fact)

func _check_fact(fact: String) -> void:
  if not GameConstants.FACTS.has(fact):
    push_warning("Unknown fact \"%s\": add it to GameConstants.FACTS." % fact)
