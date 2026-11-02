class_name ItemSlot
extends Button

signal slot_selected(slot: ItemSlot)

var item: Item = null

func _ready() -> void:
  pressed.connect(_on_pressed)

func _on_pressed() -> void:
  slot_selected.emit(self)

func set_item(new_item: Item) -> void:
  item = new_item
  icon = item.icon if item != null else null
