class_name SpellSlot
extends Button

signal slot_selected(slot: SpellSlot)

var spell: Spell = null

func _ready() -> void:
  pressed.connect(_on_pressed)

func _on_pressed() -> void:
  slot_selected.emit(self)

func set_spell(new_spell: Spell) -> void:
  spell = new_spell
  icon = spell.icon if spell != null else null

func clear_slot() -> void:
  spell = null
  icon = null
