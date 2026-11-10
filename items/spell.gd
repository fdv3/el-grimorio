class_name Spell
extends Item

## Essence spent each time the spell takes effect. Casting it on something it does not affect costs nothing.
@export var essence_cost: int = 0
## Played on the target when the spell has an effect. Empty: the spell has no visual effect.
@export var cast_effect: PackedScene
