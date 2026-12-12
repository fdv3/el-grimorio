class_name Darkness
extends InteractiveObject
## Darkness that fills the house corridor. Any light shows that it is not natural, and Dispel Magic undoes it.

@export var light_sources: Array[InventoryItem] = []
## Seconds the darkness takes to fade out when it is dispelled.
@export var fade_time: float = 1.5

func get_item_rejection(item: Item) -> String:
  if item is InventoryItem and item in light_sources:
    return ""
  if item.effect == GameConstants.EFFECT_DISPEL_MAGIC:
    return ""
  return super(item)

func receive_item(item: Item) -> String:
  if item.effect == GameConstants.EFFECT_DISPEL_MAGIC:
    is_active = false
    var tween := create_tween()
    tween.tween_property(self, "modulate:a", 0.0, fade_time)
    tween.tween_callback(hide)
    return tr("The darkness fades away like smoke.")
  object_name = "magical darkness"
  return tr("The light dies at your fingertips, swallowed by the black. This darkness is not natural.")
