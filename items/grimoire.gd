class_name Grimoire
extends InventoryItem
## Book whose spells can be cast from it without learning them.

@export var spells: Array[Spell] = []

## Adds [param spell] to the book. book.tres is Local To Scene, so each game changes its own copy of it.
func add_spell(spell: Spell) -> void:
  spells.append(spell)
