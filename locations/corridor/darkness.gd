class_name Darkness
extends InteractiveObject
## Darkness beyond the west door. Any light shows that it is not natural.

@export var light_sources: Array[InventoryItem] = []

func get_item_rejection(item: Item) -> String:
  if item is InventoryItem and item in light_sources:
    return ""
  return super(item)

func receive_item(_item: Item) -> String:
  object_name = "magical darkness"
  return tr("The light dies at your fingertips, swallowed by the black. This darkness is not natural.")
