class_name ActionBar
extends Control

signal action_selected(action_id: String)

@onready var message_label: Label = $Layout/MessageBar/MessageLabel
@onready var navigation_panel: NavigationPanel = $Layout/BottomBar/BottomPanel/Navigation
@onready var actions_panel: ActionsPanel = $Layout/BottomBar/BottomPanel/Actions
@onready var inventory_panel: InventoryPanel = $Layout/BottomBar/BottomPanel/Inventory
@onready var essence_amount: Label = $Layout/BottomBar/BottomPanel/HUD/Essence/Amount
@onready var humanity_amount: Label = $Layout/BottomBar/BottomPanel/HUD/Humanity/Header/Amount
@onready var humanity_progress_bar: TextureProgressBar = $Layout/BottomBar/BottomPanel/HUD/Humanity/ProgressBar
@onready var spell_previous_button: Button = $Layout/BottomBar/BottomPanel/HUD/LearnedSpells/SpellContent/PreviousButton
@onready var spell_next_button: Button = $Layout/BottomBar/BottomPanel/HUD/LearnedSpells/SpellContent/NextButton
@onready var spell_slots: HBoxContainer = $Layout/BottomBar/BottomPanel/HUD/LearnedSpells/SpellContent/SpellSlots

var player_character: PlayerCharacter
var spell_scroll_index: int = 0

func _ready() -> void:
  navigation_panel.navigation_requested.connect(_on_action_button_pressed)
  actions_panel.action_selected.connect(_on_action_button_pressed)
  inventory_panel.inventory_item_selected.connect(_on_inventory_item_selected)
  spell_previous_button.pressed.connect(_on_spell_previous_button_pressed)
  spell_next_button.pressed.connect(_on_spell_next_button_pressed)
  for child in spell_slots.get_children():
    var slot := child as SpellSlot
    if slot != null:
      slot.slot_selected.connect(_on_spell_slot_selected)
  _refresh_spell_view()

func _on_inventory_item_selected(item_id: String) -> void:
  print("Objeto seleccionado: ", item_id) # FIXME: to remove

func _on_action_button_pressed(action_id: String) -> void:
  print("Acción seleccionada: ", action_id) #FIXME: to remove
  action_selected.emit(action_id)

func show_message(message: String) -> void:
  message_label.text = message

func set_player_character(new_player: PlayerCharacter) -> void:
  if player_character == new_player:
    return
  if player_character != null:
    if player_character.essence_changed.is_connected(_refresh_hud_view):
      player_character.essence_changed.disconnect(_refresh_hud_view)
    if player_character.humanity_changed.is_connected(_refresh_hud_view):
      player_character.humanity_changed.disconnect(_refresh_hud_view)
    if player_character.learned_spells_changed.is_connected(_refresh_spell_view):
      player_character.learned_spells_changed.disconnect(_refresh_spell_view)
  player_character = new_player
  inventory_panel.set_player_character(player_character)
  if player_character != null:
    player_character.selected_inventory_item_id = ""
    if not player_character.essence_changed.is_connected(_refresh_hud_view):
      player_character.essence_changed.connect(_refresh_hud_view)
    if not player_character.humanity_changed.is_connected(_refresh_hud_view):
      player_character.humanity_changed.connect(_refresh_hud_view)
    if not player_character.learned_spells_changed.is_connected(_refresh_spell_view):
      player_character.learned_spells_changed.connect(_refresh_spell_view)
  _refresh_hud_view()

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
