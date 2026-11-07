class_name HUDPanel
extends PanelContainer

signal spell_selected(spell: Spell)
signal spell_hovered(spell: Spell)

@onready var essence_amount: Label = %Essence/Amount
@onready var humanity_amount: Label = %Humanity/Header/Amount
@onready var humanity_progress_bar: TextureProgressBar = %Humanity/ProgressBar
@onready var spell_carousel: Carousel = %SpellCarousel

var _player_character: PlayerCharacter

func _ready() -> void:
  humanity_progress_bar.max_value = GameConstants.MAX_HUMANITY
  spell_carousel.item_selected.connect(_on_spell_selected)
  spell_carousel.item_hovered.connect(_on_spell_hovered)

func _on_spell_selected(item: Item) -> void:
  spell_selected.emit(item as Spell)

func _on_spell_hovered(item: Item) -> void:
  spell_hovered.emit(item as Spell)

func _refresh_spell_view() -> void:
  if _player_character == null:
    spell_carousel.set_items([])
    return
  spell_carousel.set_items(_player_character.get_learned_spells())

func set_player_character(new_player: PlayerCharacter) -> void:
  if _player_character == new_player:
    return
  if _player_character != null:
    if _player_character.essence_changed.is_connected(_refresh_hud_view):
      _player_character.essence_changed.disconnect(_refresh_hud_view)
    if _player_character.humanity_changed.is_connected(_refresh_hud_view):
      _player_character.humanity_changed.disconnect(_refresh_hud_view)
    if _player_character.learned_spells_changed.is_connected(_refresh_spell_view):
      _player_character.learned_spells_changed.disconnect(_refresh_spell_view)
  _player_character = new_player
  if _player_character != null:
    if not _player_character.essence_changed.is_connected(_refresh_hud_view):
      _player_character.essence_changed.connect(_refresh_hud_view)
    if not _player_character.humanity_changed.is_connected(_refresh_hud_view):
      _player_character.humanity_changed.connect(_refresh_hud_view)
    if not _player_character.learned_spells_changed.is_connected(_refresh_spell_view):
      _player_character.learned_spells_changed.connect(_refresh_spell_view)
  _refresh_hud_view()
  _refresh_spell_view()

func _update_humanity_color() -> void:
  var ratio: float = float(_player_character.humanity) / GameConstants.MAX_HUMANITY
  var color: Color
  if ratio > 0.75:
    color = Color("78b268")
  elif ratio > 0.5:
    color = Color("ceaa52")
  elif ratio > 0.25:
    color = Color("cc7a42")
  else:
    color = Color("b84242")
  # Both textures are grey, so one tint colours the fill and darkens the empty part.
  humanity_progress_bar.tint_progress = color
  humanity_progress_bar.tint_under = color

func _refresh_hud_view() -> void:
  if _player_character == null:
    essence_amount.text = "0"
    humanity_amount.text = "0/" + str(GameConstants.MAX_HUMANITY)
    humanity_progress_bar.value = 0
    return
  essence_amount.text = str(_player_character.essence)
  humanity_amount.text = str(_player_character.humanity) + "/" + str(GameConstants.MAX_HUMANITY)
  humanity_progress_bar.value = _player_character.humanity
  _update_humanity_color()
