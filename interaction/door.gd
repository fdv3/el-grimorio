class_name Door
extends InteractiveObject
## Always navigable: being open is a separate state, so Go to on a closed door explains why instead of ignoring it.

## Lock that must be open before the door can be opened. Empty: the door has no lock.
@export var lock: Lock
@export var is_open: bool = false

func open() -> String:
  if is_open:
    return tr("The door is already open.")
  if lock != null and lock.is_locked:
    return tr("The door is locked.")
  is_open = true
  return tr("The door opens.")

func close() -> String:
  if not is_open:
    return tr("The door is already closed.")
  is_open = false
  return tr("The door closes.")

func get_go_to_rejection() -> String:
  if not is_open:
    return tr("The door is closed.")
  return super()
