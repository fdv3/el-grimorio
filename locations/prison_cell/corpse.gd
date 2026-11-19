class_name Corpse
extends InteractiveObject
## Hanging corpse with a key hidden in its mouth. Telekinesis draws the key out.

@export var hidden_item: InventoryItem
## Hints at the hidden item; removed with it.
@export var glint: Glint

func get_item_rejection(item: Item) -> String:
  if hidden_item == null or item.effect != GameConstants.EFFECT_TELEKINESIS:
    return super(item)
  return ""

func receive_item(_item: Item) -> String:
  glint.queue_free()
  return tr("Something slides out from between his teeth and flies into your hand: a key.")

func release_item() -> InventoryItem:
  var item: InventoryItem = hidden_item
  hidden_item = null
  return item

func examine() -> String:
  if hidden_item != null:
    return super()
  return tr("His mouth hangs open, empty now. Whatever he was hiding is yours.")
