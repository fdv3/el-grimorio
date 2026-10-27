class_name ActionBar
extends Control

signal action_selected(action_id: String)

@onready var examine_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/ExamineButton
@onready var use_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/UseButton
@onready var take_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/TakeButton
@onready var cast_spell_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/CastSpellButton
@onready var open_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/OpenButton
@onready var close_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/CloseButton
@onready var push_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/PushButton
@onready var pull_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/PullButton
@onready var talk_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/TalkButton
@onready var go_to_button: Button = $Layout/BottomBar/BottomPanel/Navigation/GoToButton
@onready var go_back_button: Button = $Layout/BottomBar/BottomPanel/Navigation/GoBackButton
@onready var message_label: Label = $Layout/MessageBar/MessageLabel
@onready var previous_button: Button = $Layout/BottomBar/BottomPanel/Inventory/InventoryContent/PreviousButton
@onready var next_button: Button = $Layout/BottomBar/BottomPanel/Inventory/InventoryContent/NextButton
@onready var inventory_slots: HBoxContainer = $Layout/BottomBar/BottomPanel/Inventory/InventoryContent/InventorySlots
var player_character: PlayerCharacter
var inventory_scroll_index: int = 0

func _ready() -> void:
  examine_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_EXAMINE))
  use_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_USE))
  take_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_TAKE))
  cast_spell_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_CAST_SPELL))
  open_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_OPEN))
  close_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_CLOSE))
  push_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_PUSH))
  pull_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_PULL))
  talk_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_TALK_TO))
  go_to_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_GO_TO))
  go_back_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_GO_BACK))
  previous_button.pressed.connect(_on_previous_button_pressed)
  next_button.pressed.connect(_on_next_button_pressed)
  for child in inventory_slots.get_children():
    var slot := child as InventorySlot

    slot.slot_selected.connect(_on_inventory_slot_selected)
  _refresh_inventory_view()

func _on_action_button_pressed(action_id: String) -> void:
  print("Acción seleccionada: ", action_id) #FIXME: to remove
  action_selected.emit(action_id)

func show_message(message: String) -> void:
  message_label.text = message

func _on_previous_button_pressed() -> void:
  if player_character == null:
    return
  inventory_scroll_index = maxi(0, inventory_scroll_index - 1)
  _refresh_inventory_view()

func _on_next_button_pressed() -> void:
  if player_character == null:
    return
  var max_index: int = maxi(0, player_character.inventory.get_item_count() - GameConstants.VISIBLE_INVENTORY_SLOTS)

  inventory_scroll_index = mini(inventory_scroll_index + 1, max_index)
  _refresh_inventory_view()

func _refresh_inventory_view() -> void:
  if player_character == null:
    for i in range(GameConstants.VISIBLE_INVENTORY_SLOTS):
      var slot := inventory_slots.get_child(i) as InventorySlot

      slot.clear_slot()
    previous_button.disabled = true
    next_button.disabled = true
    return
  var selected_item_id: String = player_character.selected_inventory_item_id

  if not selected_item_id.is_empty() and not player_character.inventory.has_item(selected_item_id):
    player_character.selected_inventory_item_id = ""
  var items: Array[Dictionary] = player_character.inventory.get_items()
  var max_index: int = maxi(0, items.size() - GameConstants.VISIBLE_INVENTORY_SLOTS)

  inventory_scroll_index = clampi(inventory_scroll_index, 0, max_index)
  for i in range(GameConstants.VISIBLE_INVENTORY_SLOTS):
    var slot := inventory_slots.get_child(i) as InventorySlot
    var item_index: int = inventory_scroll_index + i

    if item_index < items.size():
      var item: Dictionary = items[item_index]

      slot.set_item(item["id"], item["icon"])
    else:
      slot.clear_slot()
  previous_button.disabled = inventory_scroll_index == 0
  next_button.disabled = inventory_scroll_index >= max_index

func set_player_character(new_player: PlayerCharacter) -> void:
  if player_character == new_player:
    return
  if player_character != null and player_character.inventory.inventory_changed.is_connected(_refresh_inventory_view):
    player_character.inventory.inventory_changed.disconnect(_refresh_inventory_view)
  player_character = new_player
  if player_character != null:
    player_character.selected_inventory_item_id = ""
    if not player_character.inventory.inventory_changed.is_connected(_refresh_inventory_view):
      player_character.inventory.inventory_changed.connect(_refresh_inventory_view)
  inventory_scroll_index = 0
  _refresh_inventory_view()

func _on_inventory_slot_selected(slot: InventorySlot) -> void:
  if slot.item_id.is_empty():
    return
  if player_character == null:
    push_warning("ActionBar: player character is not assigned.")
    return
  player_character.selected_inventory_item_id = slot.item_id
  print("Objeto seleccionado: ", player_character.selected_inventory_item_id) #FIXME: to remove
