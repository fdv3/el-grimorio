class_name BookPage
extends PanelContainer
## Open grimoire: shows the spells written in it.

signal item_clicked(item: Item)
signal item_hovered(item: Item)

@export var spells: Array[Spell] = []

@onready var _spell_carousel: Carousel = %SpellCarousel

func _ready() -> void:
  _spell_carousel.set_items(spells)
  _spell_carousel.item_selected.connect(_on_spell_selected)
  _spell_carousel.item_hovered.connect(_on_spell_hovered)

func _on_spell_selected(item: Item) -> void:
  item_clicked.emit(item)

func _on_spell_hovered(item: Item) -> void:
  item_hovered.emit(item)
