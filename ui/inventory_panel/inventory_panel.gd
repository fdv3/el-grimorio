class_name InventoryPanel
extends VBoxContainer

signal inventory_item_selected(item_id: String)

@onready var previous_button: Button = $InventoryContent/PreviousButton
@onready var next_button: Button = $InventoryContent/NextButton
@onready var inventory_slots: HBoxContainer = $InventoryContent/InventorySlots
@onready var money_slot: InventorySlot = $InventoryContent/InventorySlots/MoneySlot

var player_character: PlayerCharacter
var inventory_scroll_index: int = 0
var inventory_item_slots: Array[InventorySlot] = []
var visible_inventory_slots: int = 0

func _ready() -> void:
  previous_button.pressed.connect(_on_previous_button_pressed)
  next_button.pressed.connect(_on_next_button_pressed)
  for child in inventory_slots.get_children():
    if child.name.begins_with("InventorySlot"):
      var slot := child as InventorySlot
      if slot != null:
        inventory_item_slots.append(slot)
        slot.slot_selected.connect(_on_inventory_slot_selected)
  visible_inventory_slots = inventory_item_slots.size()
  _refresh_inventory_view()

func _on_previous_button_pressed() -> void:
  if player_character == null:
    return
  inventory_scroll_index = maxi(0, inventory_scroll_index - 1)
  _refresh_inventory_view()

func _on_next_button_pressed() -> void:
  if player_character == null:
    return
  var max_index: int = maxi(0, player_character.inventory.get_item_count() - visible_inventory_slots)
  inventory_scroll_index = mini(inventory_scroll_index + 1, max_index)
  _refresh_inventory_view()

func _refresh_inventory_view() -> void:
  if player_character == null:
    money_slot.clear_slot()
    for slot in inventory_item_slots:
      slot.clear_slot()
    previous_button.disabled = true
    next_button.disabled = true
    return
  money_slot.set_amount(player_character.inventory.money)
  money_slot.show_amount()
  var selected_item_id: String = player_character.selected_inventory_item_id
  if not selected_item_id.is_empty() and not player_character.inventory.has_item(selected_item_id):
    player_character.selected_inventory_item_id = ""
  var items: Array[InventoryItem] = player_character.inventory.get_items()
  var max_index: int = maxi(0, items.size() - visible_inventory_slots)
  inventory_scroll_index = clampi(inventory_scroll_index, 0, max_index)
  for i in range(inventory_item_slots.size()):
    var slot: InventorySlot = inventory_item_slots[i]
    var item_index: int = inventory_scroll_index + i
    if item_index < items.size():
      slot.set_item(items[item_index])
    else:
      slot.clear_slot()
  previous_button.disabled = inventory_scroll_index == 0
  next_button.disabled = inventory_scroll_index >= max_index

func _on_inventory_slot_selected(slot: InventorySlot) -> void:
  if player_character == null:
    push_warning("InventoryPanel: player character is not assigned.")
    return
  if slot.item == null:
    return
  player_character.selected_inventory_item_id = slot.item.id
  inventory_item_selected.emit(slot.item.id)

func set_player_character(new_player: PlayerCharacter) -> void:
  if player_character == new_player:
    return
  if player_character != null and player_character.inventory.inventory_changed.is_connected(_refresh_inventory_view):
    player_character.inventory.inventory_changed.disconnect(_refresh_inventory_view)
  player_character = new_player
  if player_character != null and not player_character.inventory.inventory_changed.is_connected(_refresh_inventory_view):
    player_character.inventory.inventory_changed.connect(_refresh_inventory_view)
  inventory_scroll_index = 0
  _refresh_inventory_view()
