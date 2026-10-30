class_name InventorySlot
extends Button

signal slot_selected(slot: InventorySlot)

@onready var amount: Label = $Amount

var item: InventoryItem = null

func _ready() -> void:
  if not pressed.is_connected(_on_pressed):
    pressed.connect(_on_pressed)

func _on_pressed() -> void:
  slot_selected.emit(self)

func set_item(new_item: InventoryItem) -> void:
  item = new_item
  self.icon = item.icon if item != null else null

func clear_slot() -> void:
  item = null
  self.icon = null
  amount.hide()

func set_amount(new_amount: int) -> void:
  amount.text = str(new_amount)

func show_amount() -> void:
  amount.show()

func hide_amount() -> void:
  amount.hide()
