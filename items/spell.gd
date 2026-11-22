class_name Spell
extends Item

## Essence spent each time the spell takes effect. Casting it on something it does not affect costs nothing.
@export var essence_cost: int = 0
## Humanity lost per point of essence the spell takes from its target.
@export var humanity_cost_per_essence: int = 0
## Played on the target when the spell has an effect. Empty: the spell has no visual effect.
@export var cast_effect: PackedScene

func get_stats_text() -> String:
  var lines: PackedStringArray = [tr("Level {level}").format({"level": level})]
  if essence_cost != 0:
    lines.append(tr("Essence -{cost}").format({"cost": essence_cost}))
  if humanity_cost_per_essence != 0:
    lines.append(tr("Humanity -{cost} per essence").format({"cost": humanity_cost_per_essence}))
  return "\n".join(lines)
