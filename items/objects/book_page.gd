class_name BookPage
extends PanelContainer
## Open grimoire: shows the spells written in it.

@export var spells: Array[Spell] = []

@onready var _spell_carousel: Carousel = %SpellCarousel

func _ready() -> void:
  _spell_carousel.set_items(spells)
