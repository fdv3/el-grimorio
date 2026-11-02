class_name HUDPanel
extends VBoxContainer

@onready var essence_amount: Label = $Essence/Amount
@onready var humanity_amount: Label = $Humanity/Header/Amount
@onready var humanity_progress_bar: TextureProgressBar = $Humanity/ProgressBar
@onready var spell_carousel: Carousel = $LearnedSpells/SpellCarousel

var player_character: PlayerCharacter

func _ready() -> void:
  humanity_progress_bar.max_value = GameConstants.MAX_HUMANITY
  spell_carousel.item_selected.connect(_on_spell_selected)

func _on_spell_selected(item: Item) -> void:
  if player_character == null:
    push_warning("HUDPanel: player character is not assigned.")
    return
  player_character.selected_spell = item as Spell

func _refresh_spell_view() -> void:
  if player_character == null:
    spell_carousel.set_items([])
    return
  spell_carousel.set_items(player_character.get_learned_spells())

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
  var ratio: float = float(player_character.humanity) / GameConstants.MAX_HUMANITY # This works even if MAX_HUMANITY changes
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
    humanity_progress_bar.value = 0
    return
  essence_amount.text = str(player_character.essence)
  humanity_amount.text = str(player_character.humanity) + "/" + str(GameConstants.MAX_HUMANITY)
  humanity_progress_bar.value = player_character.humanity
  _update_humanity_color()
