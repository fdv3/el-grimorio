class_name ActionManager
extends Node
## Applies the player's selected action to interactive objects and to the items and spells of the action bar.
## It does not reference other systems: it is driven by its public methods and reports through signals.

## [param message] is already translated, with names marked as [object], [item] or [spell], and results as [result].
signal message_display_requested(message: String)
signal navigation_requested(destination_view: View)
signal location_requested(location_name: String)
signal page_requested(page_scene: PackedScene)
signal page_close_requested
signal grimoire_opened(spells: Array[Spell])
signal grimoire_closed
signal sound_requested(stream: AudioStream)

var _selected_action: String = ""
## Item waiting for its target after "Use X with".
var _selected_item: Item = null
var _hovered_object: InteractiveObject = null
## Separate from _hovered_object because the scene and the action bar report the mouse independently,
## in no guaranteed order: with a single variable, the scene's exit could erase the bar's enter.
var _hovered_item: Item = null
## True while the bar shows the result of an action instead of the context message.
var _showing_result: bool = false
var _player_character: PlayerCharacter = null
## True while a spell effect plays: new actions are ignored until its result is shown.
var _is_busy: bool = false
## Item whose page is shown in the overlay, or null.
var _open_page_item: Item = null
## Grimoire whose spells are shown above the inventory, or null.
var _open_grimoire: Grimoire = null

func select_action(action_id: String) -> void:
  if _is_busy:
    return
  _selected_action = action_id
  _selected_item = null
  _showing_result = false
  message_display_requested.emit(_build_context_message())

func cancel_action() -> void:
  _clear_selection()
  _showing_result = false
  message_display_requested.emit(_build_context_message())

func set_player_character(player_character: PlayerCharacter) -> void:
  _player_character = player_character

func set_hovered_object(object: InteractiveObject) -> void:
  if object == _hovered_object:
    return
  _hovered_object = object
  _refresh_hover_message(object != null)

func set_hovered_item(item: Item) -> void:
  if item == _hovered_item:
    return
  _hovered_item = item
  _refresh_hover_message(item != null)

## Called when the overlay closes, whatever closed it (Close, a click outside or Esc).
func clear_open_page() -> void:
  _open_page_item = null

## A result stays when the mouse leaves something and is replaced when it enters something else.
func _refresh_hover_message(entered: bool) -> void:
  if _showing_result and not entered:
    return
  _showing_result = false
  message_display_requested.emit(_build_context_message())

func _build_context_message() -> String:
  var hovered_name: String = ""
  # An item in the action bar takes priority over the object in the scene.
  # Action Go to only names objects that lead somewhere or explain why they do not, so never items.
  # The selected item is never its own target ("Use X with X").
  if _hovered_item != null:
    if _selected_action != GameConstants.ACTION_GO_TO and _hovered_item != _selected_item:
      hovered_name = _mark_item_name(_hovered_item)
  elif _hovered_object != null and (_selected_action != GameConstants.ACTION_GO_TO or _hovered_object.responds_to_go_to()):
    hovered_name = _mark_object_name(_hovered_object)
  if _selected_item != null:
    var item_name: String = _mark_item_name(_selected_item)
    if hovered_name.is_empty():
      return tr("Use {item} with").format({"item": item_name})
    return tr("Use {item} with {object}").format({"item": item_name, "object": hovered_name})
  var parts: PackedStringArray = PackedStringArray()
  if not _selected_action.is_empty():
    parts.append(tr(GameConstants.ACTION_NAMES.get(_selected_action, "")))
  if not hovered_name.is_empty():
    parts.append(hovered_name)
  return " ".join(parts)

func execute_action(object: InteractiveObject) -> void:
  if object == null:
    push_warning("ActionManager.execute_action() called without an object.")
    return
  if _is_busy:
    return
  if _selected_action.is_empty():
    return
  var message: String = ""
  match _selected_action:
    GameConstants.ACTION_EXAMINE:
      message = object.examine()
    GameConstants.ACTION_USE:
      if _selected_item != null:
        message = await _use_selected_item_on(object)
      else:
        message = object.use()
    GameConstants.ACTION_TAKE:
      message = _take(object)
    GameConstants.ACTION_OPEN:
      message = object.open()
    GameConstants.ACTION_CLOSE:
      message = object.close()
    GameConstants.ACTION_GIVE:
      message = object.give()
    GameConstants.ACTION_PUSH:
      message = object.push()
    GameConstants.ACTION_PULL:
      message = _take(object) if object.pull_takes else object.pull()
    GameConstants.ACTION_TALK_TO:
      message = object.talk_to()
    GameConstants.ACTION_GO_TO:
      # An object that ignores "Go to" keeps the action "Go to" selected, so the player can pick another one.
      if not object.responds_to_go_to():
        return
      message = object.get_go_to_rejection()
      if message.is_empty():
        # Cleared before navigating: emitting is synchronous, and entering the view may show its own message.
        show_result("")
        if not object.destination_location.is_empty():
          location_requested.emit(object.destination_location)
        else:
          navigation_requested.emit(object.destination_view)
        return
  show_result(message)

func _take(object: InteractiveObject) -> String:
  var message: String = object.take()
  var item: InventoryItem = object.pick_up()
  if item != null:
    _player_character.inventory.add_item(item)
    if object.take_humanity_change != 0:
      message += " " + _change_humanity(object.take_humanity_change)
  return message

func execute_action_on_item(item: Item) -> void:
  if item == null:
    push_warning("ActionManager.execute_action_on_item() called without an item.")
    return
  if _is_busy:
    return
  if _selected_action.is_empty():
    return
  if _selected_item != null:
    if item == _selected_item:
      return
    if _selected_item is SpellScroll and item is Grimoire:
      show_result(_copy_scroll(_selected_item as SpellScroll, item as Grimoire))
    else:
      show_result(_combine_items(_selected_item, item))
    return
  match _selected_action:
    GameConstants.ACTION_USE, GameConstants.ACTION_OPEN when item is Grimoire:
      _open_grimoire = item as Grimoire
      show_result("")
      grimoire_opened.emit(_open_grimoire.spells)
    GameConstants.ACTION_CLOSE when item == _open_grimoire:
      _open_grimoire = null
      show_result("")
      grimoire_closed.emit()
    GameConstants.ACTION_USE, GameConstants.ACTION_OPEN when item.page_scene != null and (_selected_action == GameConstants.ACTION_OPEN or not item.needs_target):
      _open_page_item = item
      if item is Note:
        _player_character.learn_fact((item as Note).fact)
      show_result("")
      page_requested.emit(item.page_scene)
    GameConstants.ACTION_CLOSE when item == _open_page_item:
      show_result("")
      page_close_requested.emit()
    GameConstants.ACTION_EXAMINE:
      show_result(tr(item.description))
    GameConstants.ACTION_USE when item is SpellScroll and not _player_character.knows((item as SpellScroll).fact):
      show_result(tr("You should read it first."))
    GameConstants.ACTION_USE:
      if item.needs_target:
        _selected_item = item
        # The target is in the scene, which an open page covers.
        if _open_page_item != null:
          page_close_requested.emit()
        message_display_requested.emit(_build_context_message())
      else:
        show_result(item.use_alone(_player_character))
    GameConstants.ACTION_TAKE when item is InventoryItem:
      show_result(item.get_response(_selected_action, "It is already in your inventory."))
    GameConstants.ACTION_GO_TO:
      return
    _:
      show_result(item.get_response(_selected_action, "You cannot do that with this object."))

## "Use X with Y" between two items of the action bar: if [param item_x] is the item that [param item_y]
## combines with, [param item_y] is replaced in the inventory by its combination_result.
func _combine_items(item_x: Item, item_y: Item) -> String:
  var target := item_y as InventoryItem
  if target != null and target.combines_with == item_x:
    _player_character.inventory.replace_item(target.id, target.combination_result)
    sound_requested.emit(target.combination_sound)
    return tr(target.combination_text_key)
  if target != null and target.item_rejections.has(item_x.id):
    return tr(target.item_rejections[item_x.id])
  return item_x.get_no_effect_text()

## Copies the spell of [param scroll] into [param grimoire] for half its essence cost, rounded up.
## Here and not in the grimoire because it charges the player. The scroll is spent.
func _copy_scroll(scroll: SpellScroll, grimoire: Grimoire) -> String:
  var cost: int = ceili(scroll.spell.essence_cost / 2.0)
  if not _player_character.spend_essence(cost):
    return tr("You do not have enough essence.")
  grimoire.add_spell(scroll.spell)
  _player_character.inventory.remove_item(scroll.id)
  # Shows the new spell if the grimoire is open.
  if grimoire == _open_grimoire:
    grimoire_opened.emit(grimoire.spells)
  var parts: PackedStringArray = [
    tr("You copy the spell into the book."),
    tr("You have spent {cost} essence.").format({"cost": cost}),
    tr("The scroll crumbles to dust."),
  ]
  return " ".join(parts)

func _use_selected_item_on(object: InteractiveObject) -> String:
  # The selection can change while the effect plays, so keep the item used.
  var item: Item = _selected_item
  # A scroll is cast as the spell written on it, and spent if the spell takes effect.
  var scroll := item as SpellScroll
  if scroll != null:
    item = scroll.spell
  var spell := item as Spell
  if spell != null and spell.effect == GameConstants.EFFECT_ABSORB_ESSENCE:
    return await _absorb_essence(object, spell)
  var rejection: String = object.get_item_rejection(item)
  if not rejection.is_empty():
    return rejection
  if spell != null:
    if not _player_character.spend_essence(spell.essence_cost):
      return tr("You do not have enough essence.")
    _is_busy = true
    await object.play_cast_effect(spell)
    _is_busy = false
  var result: String = object.receive_item(item)
  var released: InventoryItem = object.release_item()
  if released != null:
    _player_character.inventory.add_item(released)
  var replacement: InventoryItem = object.get_replacement_after_use(item)
  if replacement != null:
    _player_character.inventory.replace_item(item.id, replacement)
  if spell != null and spell.essence_cost > 0:
    result += " " + tr("You have spent {cost} essence.").format({"cost": spell.essence_cost})
  if scroll != null:
    _player_character.inventory.remove_item(scroll.id)
    result += " " + tr("The scroll crumbles to dust.")
  return result

## Takes all the essence of [param object] and charges its humanity cost.
## Here and not in the objects because it works the same on any of them and gives the essence to the player.
func _absorb_essence(object: InteractiveObject, spell: Spell) -> String:
  if object.essence <= 0:
    return tr("Nothing happens.")
  var amount: int = object.essence
  object.essence = 0
  _is_busy = true
  await object.play_cast_effect(spell)
  _is_busy = false
  _player_character.essence += amount
  var parts: PackedStringArray = [
    tr("A cold current flows into you."),
    tr("You recover {amount} essence.").format({"amount": amount}),
    _change_humanity(-amount * spell.humanity_cost_per_essence),
  ]
  return " ".join(parts)

## Clears the selected action and shows [param message] until the mouse enters something else.
## An empty message just clears the bar.
func show_result(message: String) -> void:
  _clear_selection()
  _showing_result = not message.is_empty()
  if _showing_result:
    var tag: String = GameConstants.MESSAGE_TAG_RESULT
    message = "[%s]%s[/%s]" % [tag, message, tag]
  message_display_requested.emit(message)

## Marks [param view] as visited and, the first time, shows its text and charges its humanity cost.
func enter_view(view: View) -> void:
  if view.is_visited:
    return
  view.is_visited = true
  var parts: PackedStringArray = []
  if not view.first_visit_text_key.is_empty():
    parts.append(tr(view.first_visit_text_key))
  if view.first_visit_humanity_change != 0:
    parts.append(_change_humanity(view.first_visit_humanity_change))
  if not parts.is_empty():
    show_result(" ".join(parts))

func _clear_selection() -> void:
  _selected_action = ""
  _selected_item = null

func _mark_object_name(object: InteractiveObject) -> String:
  var tag: String = GameConstants.NAME_TAG_OBJECT
  return "[%s]%s[/%s]" % [tag, tr(object.object_name), tag]

func _mark_item_name(item: Item) -> String:
  var tag: String = GameConstants.NAME_TAG_SPELL if item is Spell else GameConstants.NAME_TAG_ITEM
  return "[%s]%s[/%s]" % [tag, tr(item.item_name), tag]

## Changes the player's humanity by [param amount] (negative takes it away) and returns the text that says so.
func _change_humanity(amount: int) -> String:
  _player_character.humanity += amount
  if amount < 0:
    return tr("You lose {amount} humanity.").format({"amount": -amount})
  return tr("You recover {amount} humanity.").format({"amount": amount})
