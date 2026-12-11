class_name InteractiveObject
extends Area2D

signal object_mouse_entered(object: InteractiveObject)
signal object_mouse_exited(object: InteractiveObject)
signal object_left_clicked(object: InteractiveObject)

@export var object_name: String = ""
@export var is_active: bool = true:
  set(value):
    is_active = value
    input_pickable = value
## Item the player gets with Take. Empty: Take only shows its text.
@export var inventory_item: InventoryItem
@export var is_navigable: bool = false
@export var destination_view: View
## Location that "Go to" takes the player to, entering its default view. Written as the node name under Locations (e.g. "Corridor").
## Only for exits to another location: destination_view cannot point at a node in a different scene.
@export var destination_location: String = ""
## Humanity changed when Take gives the player an item: positive recovers it, negative takes it.
@export var take_humanity_change: int = 0
## If true, Pull takes the object.
@export var pull_takes: bool = false
## Essence that Absorb Essence takes from this object; 0 once absorbed.
## Only scene objects have essence: an object that can be taken must keep 0.
@export var essence: int = 0

@export_group("Responses")
@export var examine_text_key: String = ""
@export var use_text_key: String = ""
@export var take_text_key: String = ""
@export var open_text_key: String = ""
@export var close_text_key: String = ""
@export var give_text_key: String = ""
@export var push_text_key: String = ""
@export var pull_text_key: String = ""
@export var talk_to_text_key: String = ""
## Shown when the player uses Go to on this object and it does not lead anywhere. Empty: Go to ignores the object.
@export var go_to_text_key: String = ""
## Shown when the item that inventory_item combines with is used on this object, which takes and combines it in one step.
## Empty: the combination text of the item.
@export var combine_text_key: String = ""
## Custom answers for items used on this object that have no effect on it (item id → text key).
@export var item_rejections: Dictionary[String, String] = {}

var _sound_player: AudioStreamPlayer = null

func _ready() -> void:
  if object_name.is_empty() and inventory_item != null:
    object_name = inventory_item.item_name
  if essence > 0 and inventory_item != null:
    push_warning("%s can be taken and has essence: only scene objects can be absorbed." % name)
  if destination_view != null and not destination_location.is_empty():
    push_warning("%s has both destination_view and destination_location: only destination_location is used." % name)
  mouse_entered.connect(_on_mouse_entered)
  mouse_exited.connect(_on_mouse_exited)
  input_event.connect(_on_input_event)

func examine() -> String:
  if examine_text_key.is_empty() and inventory_item != null:
    return tr(inventory_item.description)
  return _respond(examine_text_key, GameConstants.ACTION_EXAMINE, "There is nothing remarkable about this object.")

func use() -> String:
  if use_text_key.is_empty() and inventory_item != null:
    return tr("You would have to pick it up first.")
  return _respond(use_text_key, GameConstants.ACTION_USE, "You cannot do that with this object.")

func take() -> String:
  if take_text_key.is_empty():
    return tr("You cannot take this object.")
  return tr(take_text_key)

func open() -> String:
  return _respond(open_text_key, GameConstants.ACTION_OPEN, "You cannot open this object.")

func close() -> String:
  return _respond(close_text_key, GameConstants.ACTION_CLOSE, "You cannot close this object.")

func give() -> String:
  return _respond(give_text_key, GameConstants.ACTION_GIVE, "You cannot give anything to this object.")

func push() -> String:
  return _respond(push_text_key, GameConstants.ACTION_PUSH, "You cannot push this object.")

func pull() -> String:
  return _respond(pull_text_key, GameConstants.ACTION_PULL, "You cannot pull this object.")

func talk_to() -> String:
  return _respond(talk_to_text_key, GameConstants.ACTION_TALK_TO, "You cannot talk to this object.")

## Own text if it has one; otherwise, the answer of the item it becomes in the inventory.
func _respond(own_key: String, action_id: String, default_text: String) -> String:
  if not own_key.is_empty():
    return tr(own_key)
  if inventory_item != null:
    return inventory_item.get_response(action_id, default_text)
  return tr(default_text)

func _on_mouse_entered() -> void:
  object_mouse_entered.emit(self)

func _on_mouse_exited() -> void:
  object_mouse_exited.emit(self)

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
  if event is InputEventMouseButton:
    if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
      object_left_clicked.emit(self)
      get_viewport().set_input_as_handled() # Does not stop _unhandled_input() handlers: they run earlier and have already received this click.

## Removes the object from the scene and returns the item it becomes in the inventory, or null if it cannot be taken.
func pick_up() -> InventoryItem:
  if inventory_item == null:
    return null
  is_active = false
  hide()
  return inventory_item

## Returns why [param item] has no effect on this object, or an empty string if it has one.
## Separate from receive_item() so the essence (in case of a spell) can be checked before the effect is applied.
func get_item_rejection(item: Item) -> String:
  if inventory_item != null and inventory_item.combines_with == item:
    return ""
  if item_rejections.has(item.id):
    return tr(item_rejections[item.id])
  if inventory_item != null and inventory_item.item_rejections.has(item.id):
    return tr(inventory_item.item_rejections[item.id])
  return item.get_no_effect_text()

## Applies the effect of [param item]. Only called when get_item_rejection() returned an empty string.
## By default, [param item] combines with the inventory_item: the object is taken and becomes its combination_result.
func receive_item(_item: Item) -> String:
  pick_up()
  play_sound(inventory_item.combination_sound)
  if combine_text_key.is_empty():
    return tr(inventory_item.combination_text_key)
  return tr(combine_text_key)

## Item the player gets after receive_item(), or null.
func release_item() -> InventoryItem:
  if inventory_item == null or is_active:
    return null
  return inventory_item.combination_result

## Returns the item that replaces [param item] after being used on this object.
## Null: [param item] stays as it is.
func get_replacement_after_use(_item: Item) -> InventoryItem:
  return null

## True if Go to does something with this object: it leads somewhere or explains why it does not.
func responds_to_go_to() -> bool:
  return is_navigable or not go_to_text_key.is_empty()

## Empty if Go to can take the player to destination_view; otherwise, the reason it cannot.
func get_go_to_rejection() -> String:
  if not is_navigable:
    return tr(go_to_text_key)
  if destination_view == null and destination_location.is_empty():
    push_warning("%s is navigable but has no destination_view or destination_location." % name)
    return tr("You cannot go there.")
  return ""

## Plays the cast effect of [param spell] on this object. Await it to continue when the effect ends.
func play_cast_effect(spell: Spell) -> void:
  if spell.cast_effect == null:
    return
  var effect: SpellEffect = spell.cast_effect.instantiate()
  add_child(effect)
  await effect.finished

## Plays [param stream] from this object. All its sounds share one player, so a new one cuts the previous one.
func play_sound(stream: AudioStream) -> void:
  if stream == null:
    return
  if _sound_player == null:
    _sound_player = AudioStreamPlayer.new()
    add_child(_sound_player)
  _sound_player.stream = stream
  _sound_player.play()
