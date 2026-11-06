class_name Lock
extends InteractiveObject

## Opens with any item (spell, picklock...) whose effect opens locks and whose level is this one or higher.
@export var lock_level: int = 1
@export var is_locked: bool = true

func get_item_rejection(item: Item) -> String:
  if not is_locked or item.effect != GameConstants.EFFECT_OPEN_LOCKS:
    return super(item)
  if item.level < lock_level:
    return tr("This lock is too strong.")
  return ""

func receive_item(_item: Item) -> String:
  is_locked = false
  return tr("The lock opens with a click.")
