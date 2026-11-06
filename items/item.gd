class_name Item
extends Resource

@export var id: String = ""
@export var item_name: String = ""
@export var icon: Texture2D
@export_multiline var description: String = ""
## If false, Use acts on its own (e.g. a lamp that turns on); if true, it waits for a target ("Use X with...").
@export var needs_target: bool = true
## What the item does. Objects compare it with the GameConstants.EFFECT_* values.
@export var effect: String = ""
## Strength of the effect: it only works on targets (e.g. locks) of this level or lower.
@export var level: int = 1
