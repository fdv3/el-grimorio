class_name InventorySlot
extends Button

signal slot_selected(slot: InventorySlot)

@onready var item_icon: TextureRect = $ItemIcon
var item_id: String = ""

func _ready() -> void:
  pressed.connect(_on_pressed)

func _on_pressed() -> void:
  slot_selected.emit(self)

func set_item(new_item_id: String, icon_texture: Texture2D) -> void:
  item_id = new_item_id
  item_icon.texture = icon_texture

func clear_slot() -> void:
  item_id = ""
  item_icon.texture = null
