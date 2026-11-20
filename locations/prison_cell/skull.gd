class_name Skull
extends InteractiveObject
## Skull with a note rolled up in one eye socket. Take draws the note out; the skull stays.

@export var hidden_item: InventoryItem

func take() -> String:
  if hidden_item == null:
    return super()
  return tr("You push your fingers into the eye socket and pull out a rolled-up paper.")

func pick_up() -> InventoryItem:
  var item: InventoryItem = hidden_item
  hidden_item = null
  return item

func examine() -> String:
  if hidden_item != null:
    return super()
  return tr("An empty skull. You would rather not touch it again.")
