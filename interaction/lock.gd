class_name Lock
extends InteractiveObject

## Opens with any item (spell, picklock...) whose effect opens locks and whose level is this one or higher.
@export var lock_level: int = 1
@export var is_locked: bool = true
## Shown when an item that opens locks is not strong enough. Empty: a generic text that suggests a stronger item exists.
@export var too_strong_text_key: String = ""
## Played when the lock opens.
@export var unlock_sound: AudioStream
## Opens this lock whatever its level.
@export var key_item: InventoryItem

func get_item_rejection(item: Item) -> String:
  if key_item != null and item == key_item:
    if is_locked:
      return ""
    return tr("The lock is already open, and it is better not to lock it again.")
  if not is_locked or item.effect != GameConstants.EFFECT_OPEN_LOCKS:
    return super(item)
  if item.level < lock_level:
    if too_strong_text_key.is_empty():
      return tr("This lock is too strong.")
    return tr(too_strong_text_key)
  return ""

func receive_item(item: Item) -> String:
  is_locked = false
  play_sound(unlock_sound)
  if item == key_item:
    return tr("The key turns. The lock opens.")
  return tr("The lock gives way.")

func examine() -> String:
  if is_locked:
    return super()
  return tr("The lock is open.")

func open() -> String:
  if is_locked:
    return super()
  return tr("The lock is already open.")

func close() -> String:
  if is_locked:
    return super()
  return tr("It took a lot to open it. Better not.")

func use() -> String:
  if is_locked:
    return super()
  return tr("The lock is already open.")
