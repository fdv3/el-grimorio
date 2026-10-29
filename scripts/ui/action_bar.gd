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
@onready var money_slot: InventorySlot = $Layout/BottomBar/BottomPanel/Inventory/InventoryContent/InventorySlots/MoneySlot
@onready var essence_amount: Label = $Layout/BottomBar/BottomPanel/HUD/Essence/Amount
@onready var humanity_amount: Label = $Layout/BottomBar/BottomPanel/HUD/Humanity/Header/Amount
@onready var humanity_progress_bar: TextureProgressBar = $Layout/BottomBar/BottomPanel/HUD/Humanity/ProgressBar
@onready var spell_previous_button: Button = $Layout/BottomBar/BottomPanel/HUD/LearnedSpells/SpellContent/PreviousButton
@onready var spell_next_button: Button = $Layout/BottomBar/BottomPanel/HUD/LearnedSpells/SpellContent/NextButton
@onready var spell_slots: HBoxContainer = $Layout/BottomBar/BottomPanel/HUD/LearnedSpells/SpellContent/SpellSlots
var player_character: PlayerCharacter
var inventory_scroll_index: int = 0
var inventory_item_slots: Array[InventorySlot] = []
var visible_inventory_slots: int = 0
var spell_scroll_index: int = 0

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
  spell_previous_button.pressed.connect(_on_spell_previous_button_pressed)
  spell_next_button.pressed.connect(_on_spell_next_button_pressed)
  for child in inventory_slots.get_children():
    if child.name.begins_with("InventorySlot"):
      var slot := child as InventorySlot

      if slot != null:
        inventory_item_slots.append(slot)
        slot.slot_selected.connect(_on_inventory_slot_selected)
  visible_inventory_slots = inventory_item_slots.size()
  _refresh_inventory_view()
  for child in spell_slots.get_children():
    var slot := child as SpellSlot

    if slot != null:
      slot.slot_selected.connect(_on_spell_slot_selected)
  _refresh_spell_view() 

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
  var items: Array[Dictionary] = player_character.inventory.get_items()
  var max_index: int = maxi(0, items.size() - visible_inventory_slots)

  inventory_scroll_index = clampi(inventory_scroll_index, 0, max_index)
  for i in range(inventory_item_slots.size()):
    var slot: InventorySlot = inventory_item_slots[i]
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
  if player_character != null:
    if player_character.inventory.inventory_changed.is_connected(_refresh_inventory_view):
      player_character.inventory.inventory_changed.disconnect(_refresh_inventory_view)
    if player_character.essence_changed.is_connected(_refresh_hud_view):
      player_character.essence_changed.disconnect(_refresh_hud_view)
    if player_character.humanity_changed.is_connected(_refresh_hud_view):
      player_character.humanity_changed.disconnect(_refresh_hud_view)
    if player_character.learned_spells_changed.is_connected(_refresh_spell_view):
      player_character.learned_spells_changed.disconnect(_refresh_spell_view)
  player_character = new_player
  if player_character != null:
    player_character.selected_inventory_item_id = ""
    if not player_character.inventory.inventory_changed.is_connected(_refresh_inventory_view):
      player_character.inventory.inventory_changed.connect(_refresh_inventory_view)
    if not player_character.essence_changed.is_connected(_refresh_hud_view):
      player_character.essence_changed.connect(_refresh_hud_view)
    if not player_character.humanity_changed.is_connected(_refresh_hud_view):
      player_character.humanity_changed.connect(_refresh_hud_view)
    if not player_character.learned_spells_changed.is_connected(_refresh_spell_view):
      player_character.learned_spells_changed.connect(_refresh_spell_view)
  inventory_scroll_index = 0
  _refresh_inventory_view()
  _refresh_hud_view()

func _on_inventory_slot_selected(slot: InventorySlot) -> void:
  if slot.item_id.is_empty():
    return
  if player_character == null:
    push_warning("ActionBar: player character is not assigned.")
    return
  player_character.selected_inventory_item_id = slot.item_id
  print("Objeto seleccionado: ", player_character.selected_inventory_item_id) #FIXME: to remove

func _update_humanity_color() -> void:
  if player_character.humanity > 75:
    humanity_progress_bar.tint_progress = Color.GREEN
  elif player_character.humanity > 50:
    humanity_progress_bar.tint_progress = Color.YELLOW
  elif player_character.humanity > 25:
    humanity_progress_bar.tint_progress = Color.ORANGE
  else:
    humanity_progress_bar.tint_progress = Color.RED

func _refresh_hud_view() -> void:
  if player_character == null:
    essence_amount.text = "0"
    humanity_amount.text = "0/" + str(GameConstants.MAX_HUMANITY)
    return
  essence_amount.text = str(player_character.essence)
  humanity_amount.text = str(player_character.humanity) + "/" + str(GameConstants.MAX_HUMANITY)
  humanity_progress_bar.max_value = GameConstants.MAX_HUMANITY
  humanity_progress_bar.value = player_character.humanity
  _update_humanity_color()

func _on_spell_slot_selected(slot: SpellSlot) -> void:
  if slot.spell == null:
    return
  player_character.selected_spell = slot.spell
  print("Hechizo seleccionado: ", player_character.selected_spell.id) #FIXME: to remove

func _refresh_spell_view() -> void:
  for child in spell_slots.get_children():
    var slot := child as SpellSlot
    
    if slot != null:
      slot.clear_slot()
  if player_character == null:
    spell_previous_button.disabled = true
    spell_next_button.disabled = true
    return
  var spells: Array[Spell] = player_character.learned_spells
  var visible_count: int = spell_slots.get_child_count()
  var max_index: int = maxi(0, spells.size() - visible_count)

  spell_scroll_index = clampi(spell_scroll_index, 0, max_index)
  for i in range(visible_count):
    var slot := spell_slots.get_child(i) as SpellSlot
    var spell_index: int = spell_scroll_index + i

    if slot != null and spell_index < spells.size():
      slot.set_spell(spells[spell_index])
  spell_previous_button.disabled = spell_scroll_index == 0
  spell_next_button.disabled = spell_scroll_index >= max_index

func _on_spell_previous_button_pressed() -> void:
  if player_character == null:
    return
  spell_scroll_index = maxi(0, spell_scroll_index - 1)
  _refresh_spell_view()

func _on_spell_next_button_pressed() -> void:
  if player_character == null:
    return
  var spell_count: int = player_character.learned_spells.size()
  var visible_count: int = spell_slots.get_child_count()
  var max_index: int = maxi(0, spell_count - visible_count)

  spell_scroll_index = mini(spell_scroll_index + 1, max_index)
  _refresh_spell_view()
