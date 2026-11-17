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

var _sound_player: AudioStreamPlayer = null

func _ready() -> void:
  mouse_entered.connect(_on_mouse_entered)
  mouse_exited.connect(_on_mouse_exited)
  input_event.connect(_on_input_event)

func examine() -> String:
  if examine_text_key.is_empty():
    return tr("There is nothing remarkable about this object.")
  return tr(examine_text_key)

func use() -> String:
  if use_text_key.is_empty():
    return tr("You cannot do that with this object.")
  return tr(use_text_key)

func take() -> String:
  if take_text_key.is_empty():
    return tr("You cannot take this object.")
  return tr(take_text_key)

func open() -> String:
  if open_text_key.is_empty():
    return tr("You cannot open this object.")
  return tr(open_text_key)

func close() -> String:
  if close_text_key.is_empty():
    return tr("You cannot close this object.")
  return tr(close_text_key)

func give() -> String:
  if give_text_key.is_empty():
    return tr("You cannot give anything to this object.")
  return tr(give_text_key)

func push() -> String:
  if push_text_key.is_empty():
    return tr("You cannot push this object.")
  return tr(push_text_key)

func pull() -> String:
  if pull_text_key.is_empty():
    return tr("You cannot pull this object.")
  return tr(pull_text_key)

func talk_to() -> String:
  if talk_to_text_key.is_empty():
    return tr("You cannot talk to this object.")
  return tr(talk_to_text_key)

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
func get_item_rejection(_item: Item) -> String:
  return tr("Nothing happens.")

## Applies the effect of [param item]. Only called when get_item_rejection() returned an empty string.
func receive_item(_item: Item) -> String:
  return ""

## True if Go to does something with this object: it leads somewhere or explains why it does not.
func responds_to_go_to() -> bool:
  return is_navigable or not go_to_text_key.is_empty()

## Empty if Go to can take the player to destination_view; otherwise, the reason it cannot.
func get_go_to_rejection() -> String:
  if not is_navigable:
    return tr(go_to_text_key)
  if destination_view == null:
    push_warning("%s is navigable but has no destination_view." % name)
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
