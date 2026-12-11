class_name InventoryItem
extends Item

@export_group("Combination")
## Item that, used with this one ("Use X with this item"), replaces this one in the inventory with its combination_result.
@export var combines_with: InventoryItem
@export var combination_result: InventoryItem
@export var combination_text_key: String = ""
@export var combination_sound: AudioStream
## Custom answers for items used with this item that have no effect on it (item id → text key).
@export var item_rejections: Dictionary[String, String] = {}
