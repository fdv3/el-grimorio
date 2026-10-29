class_name InventorySlot
extends Button

signal slot_selected(slot: InventorySlot)

@onready var amount: Label = $Amount

var item_id: String = ""

func _ready() -> void:
  pressed.connect(_on_pressed)

func _on_pressed() -> void:
  slot_selected.emit(self)

func set_item(new_item_id: String, icon_texture: Texture2D) -> void:
  item_id = new_item_id
  icon = icon_texture

func clear_slot() -> void:
  item_id = ""
  icon = null
  amount.hide()

func set_amount(new_amount: int) -> void:
  amount.text = str(new_amount)

func show_amount() -> void:
  amount.show()

func hide_amount() -> void:
  amount.hide()
