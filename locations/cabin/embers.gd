class_name Embers
extends InteractiveObject
## The embers in the cabin fireplace: they can light the torch.

@export var unlit_torch: InventoryItem
@export var lit_torch: InventoryItem
@export var light_sound: AudioStream

func get_item_rejection(item: Item) -> String:
  if item == unlit_torch:
    return ""
  return super(item)

func receive_item(_item: Item) -> String:
  play_sound(light_sound)
  return tr("You manage to light the torch with the embers.")

func get_replacement_after_use(item: Item) -> InventoryItem:
  return lit_torch if item == unlit_torch else null
