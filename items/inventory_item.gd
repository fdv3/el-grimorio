class_name InventoryItem
extends Item

@export_group("Combination")
## Item that, used with this one ("Use X with this item"), replaces this one in the inventory with its combination_result.
@export var combines_with: InventoryItem
@export var combination_result: InventoryItem
@export var combination_text_key: String = ""
@export var combination_sound: AudioStream
