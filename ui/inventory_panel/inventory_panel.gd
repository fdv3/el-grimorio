class_name InventoryPanel
extends VBoxContainer

signal inventory_item_selected(item_id: String)

@onready var money_slot: InventorySlot = $InventoryContent/MoneySlot
@onready var item_carousel: Carousel = $InventoryContent/ItemCarousel

var player_character: PlayerCharacter

func _ready() -> void:
  item_carousel.item_selected.connect(_on_item_selected)
  _refresh_inventory_view()

func _refresh_inventory_view() -> void:
  if player_character == null:
    money_slot.clear_slot()
    item_carousel.set_items([])
    return
  money_slot.set_amount(player_character.inventory.money)
  money_slot.show_amount()
  var selected_item_id: String = player_character.selected_inventory_item_id
  if not selected_item_id.is_empty() and not player_character.inventory.has_item(selected_item_id):
    player_character.selected_inventory_item_id = ""
  item_carousel.set_items(player_character.inventory.get_items())

func _on_item_selected(item: Item) -> void:
  if player_character == null:
    push_warning("InventoryPanel: player character is not assigned.")
    return
  player_character.selected_inventory_item_id = item.id
  inventory_item_selected.emit(item.id)

func set_player_character(new_player: PlayerCharacter) -> void:
  if player_character == new_player:
    return
  if player_character != null and player_character.inventory.inventory_changed.is_connected(_refresh_inventory_view):
    player_character.inventory.inventory_changed.disconnect(_refresh_inventory_view)
  player_character = new_player
  if player_character != null and not player_character.inventory.inventory_changed.is_connected(_refresh_inventory_view):
    player_character.inventory.inventory_changed.connect(_refresh_inventory_view)
  _refresh_inventory_view()
