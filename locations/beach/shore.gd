class_name Shore
extends InteractiveObject
## Fills the empty bucket with seawater.

@export var empty_bucket: InventoryItem
@export var full_bucket: InventoryItem
@export var fill_sound: AudioStream

func get_item_rejection(item: Item) -> String:
  if item == empty_bucket:
    return ""
  return super(item)

func receive_item(_item: Item) -> String:
  play_sound(fill_sound)
  return tr("You fill the bucket with freezing seawater.")

func get_replacement_after_use(item: Item) -> InventoryItem:
  return full_bucket if item == empty_bucket else null
