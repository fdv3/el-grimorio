class_name Door
extends InteractiveObject
## Always navigable: being open is a separate state, so Go to on a closed door explains why instead of ignoring it.

## Lock that must be open before the door can be opened. Empty: the door has no lock.
@export var lock: Lock
@export var is_open: bool = false
## Drawn over the background while the door is closed. Empty: the door only changes its text.
@export var closed_image: Sprite2D
## Drawn over the background while the door is open. Empty: the door only changes its text.
@export var open_image: Sprite2D
## Objects hidden behind the closed door: they only respond while it is open.
@export var revealed_objects: Array[InteractiveObject] = []
## Played when the door opens or closes.
@export var hinge_sound: AudioStream

func _ready() -> void:
  super()
  _update_open_state()

func open() -> String:
  if is_open:
    return tr("The door is already open.")
  if lock != null and lock.is_locked:
    return tr("The door is locked.")
  is_open = true
  _update_open_state()
  play_sound(hinge_sound)
  return tr("The door opens.")

func close() -> String:
  if not is_open:
    return tr("The door is already closed.")
  is_open = false
  _update_open_state()
  play_sound(hinge_sound)
  return tr("The door closes.")

## The door opens away from the player, so pushing it also opens it.
func push() -> String:
  if is_open or (lock != null and lock.is_locked):
    return super()
  return open()

func use() -> String:
  if is_open or (lock != null and lock.is_locked):
    return super()
  return open()

## The door opens away from the player, so pulling it closes it.
func pull() -> String:
  if not is_open:
    return super()
  return close()

func get_go_to_rejection() -> String:
  if not is_open:
    return tr("The door is closed.")
  return super()

func _update_open_state() -> void:
  if closed_image != null:
    closed_image.visible = not is_open
  if open_image != null:
    open_image.visible = is_open
  if lock != null:
    lock.is_active = not is_open
  for object in revealed_objects:
    object.is_active = is_open
