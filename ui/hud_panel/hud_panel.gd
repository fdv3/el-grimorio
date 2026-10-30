class_name HUDPanel
extends VBoxContainer

@onready var essence_amount: Label = $Essence/Amount
@onready var humanity_amount: Label = $Humanity/Header/Amount
@onready var humanity_progress_bar: TextureProgressBar = $Humanity/ProgressBar
@onready var spell_previous_button: Button = $LearnedSpells/SpellContent/PreviousButton
@onready var spell_next_button: Button = $LearnedSpells/SpellContent/NextButton
@onready var spell_slots: HBoxContainer = $LearnedSpells/SpellContent/SpellSlots

var player_character: PlayerCharacter
var spell_scroll_index: int = 0

func _ready() -> void:
  spell_previous_button.pressed.connect(_on_spell_previous_button_pressed)
  spell_next_button.pressed.connect(_on_spell_next_button_pressed)
  for child in spell_slots.get_children():
    var slot := child as SpellSlot
    if slot != null:
      slot.slot_selected.connect(_on_spell_slot_selected)
  _refresh_spell_view()

func _on_spell_slot_selected(slot: SpellSlot) -> void:
  if player_character == null:
    push_warning("HUDPanel: player character is not assigned.")
    return
  if slot.spell == null:
    return
  player_character.selected_spell = slot.spell

func _refresh_spell_view() -> void:
  for child in spell_slots.get_children():
    var slot := child as SpellSlot
    if slot != null:
      slot.clear_slot()
  if player_character == null:
    spell_previous_button.disabled = true
    spell_next_button.disabled = true
    return
  var spells: Array[Spell] = player_character.get_learned_spells()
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
  var spell_count: int = player_character.get_learned_spell_count()
  var visible_count: int = spell_slots.get_child_count()
  var max_index: int = maxi(0, spell_count - visible_count)
  spell_scroll_index = mini(spell_scroll_index + 1, max_index)
  _refresh_spell_view()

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
  if player_character != null:
    if not player_character.essence_changed.is_connected(_refresh_hud_view):
      player_character.essence_changed.connect(_refresh_hud_view)
    if not player_character.humanity_changed.is_connected(_refresh_hud_view):
      player_character.humanity_changed.connect(_refresh_hud_view)
    if not player_character.learned_spells_changed.is_connected(_refresh_spell_view):
      player_character.learned_spells_changed.connect(_refresh_spell_view)
  _refresh_hud_view()
  _refresh_spell_view()

func _update_humanity_color() -> void:
  var ratio: float = float(player_character.humanity) / GameConstants.MAX_HUMANITY # This works even in MAX_HUMANITY changes
  if ratio > 0.75:
    humanity_progress_bar.tint_progress = Color.GREEN
  elif ratio > 0.5:
    humanity_progress_bar.tint_progress = Color.YELLOW
  elif ratio > 0.25:
    humanity_progress_bar.tint_progress = Color.ORANGE
  else:
    humanity_progress_bar.tint_progress = Color.RED

func _refresh_hud_view() -> void:
  if player_character == null:
    essence_amount.text = "0"
    humanity_amount.text = "0/" + str(GameConstants.MAX_HUMANITY)
    humanity_progress_bar.max_value = GameConstants.MAX_HUMANITY
    humanity_progress_bar.value = 0
    return
  essence_amount.text = str(player_character.essence)
  humanity_amount.text = str(player_character.humanity) + "/" + str(GameConstants.MAX_HUMANITY)
  humanity_progress_bar.max_value = GameConstants.MAX_HUMANITY
  humanity_progress_bar.value = player_character.humanity
  _update_humanity_color()
