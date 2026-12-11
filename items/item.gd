class_name Item
extends Resource

@export var id: String = ""
@export var item_name: String = ""
@export var icon: Texture2D
@export_multiline var description: String = ""
## If false, Use acts on its own (e.g. a lamp that turns on); if true, it waits for a target ("Use X with...").
@export var needs_target: bool = true
## What the item does. Objects compare it with the GameConstants.EFFECT_* values.
@export var effect: String = ""
## Strength of the effect: it only works on targets (e.g. locks) of this level or lower.
@export var level: int = 1
## Page shown in the overlay when the item is used or opened. Empty: the item has no page.
@export var page_scene: PackedScene

@export_group("Responses")
@export var use_text_key: String = ""
@export var take_text_key: String = ""
@export var open_text_key: String = ""
@export var close_text_key: String = ""
@export var give_text_key: String = ""
@export var push_text_key: String = ""
@export var pull_text_key: String = ""
@export var talk_to_text_key: String = ""
## Shown when this item is used on something it has no effect on. Empty: "Nothing happens."
@export var no_effect_text_key: String = ""

## Answer to [param action_id] on this item in the action bar. Examine uses the description instead.
func get_response(action_id: String, default_text: String) -> String:
  var key: String = ""
  match action_id:
    GameConstants.ACTION_USE:
      key = use_text_key
    GameConstants.ACTION_TAKE:
      key = take_text_key
    GameConstants.ACTION_OPEN:
      key = open_text_key
    GameConstants.ACTION_CLOSE:
      key = close_text_key
    GameConstants.ACTION_GIVE:
      key = give_text_key
    GameConstants.ACTION_PUSH:
      key = push_text_key
    GameConstants.ACTION_PULL:
      key = pull_text_key
    GameConstants.ACTION_TALK_TO:
      key = talk_to_text_key
  if key.is_empty():
    return tr(default_text)
  return tr(key)

## Use on an item that does not need a target. Override it in items that do something.
func use_alone(_player: PlayerCharacter) -> String:
  return get_response(GameConstants.ACTION_USE, "Nothing happens.")

## Numbers shown in the slot's tooltip. Empty: no tooltip.
func get_stats_text() -> String:
  return ""

func get_no_effect_text() -> String:
  return tr("Nothing happens.") if no_effect_text_key.is_empty() else tr(no_effect_text_key)
