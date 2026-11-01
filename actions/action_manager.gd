class_name ActionManager
extends Node
## Applies the player's selected action to interactive objects.
## It does not reference other systems: it is driven by its public methods and reports through signals.

## [param message] is already translated.
signal message_display_requested(message: String)
signal navigation_requested(destination_view: Node2D)

var _selected_action: String = ""
var _hovered_object: InteractiveObject = null

func select_action(action_id: String) -> void:
  _selected_action = action_id
  message_display_requested.emit(_build_context_message())

func cancel_action() -> void:
  _selected_action = ""
  message_display_requested.emit(_build_context_message())

func set_hovered_object(object: InteractiveObject) -> void:
  _hovered_object = object
  message_display_requested.emit(_build_context_message())

func _build_context_message() -> String:
  var parts: PackedStringArray = PackedStringArray()
  if not _selected_action.is_empty():
    parts.append(tr(GameConstants.ACTION_NAMES.get(_selected_action, "")))
  # Action Go to only names objects that lead somewhere.
  if _hovered_object != null and (_selected_action != GameConstants.ACTION_GO_TO or _hovered_object.is_navigable):
    parts.append(tr(_hovered_object.object_name))
  return " ".join(parts)

func execute_action(object: InteractiveObject) -> void:
  if object == null:
    push_warning("ActionManager.execute_action() called without an object.")
    return
  if _selected_action.is_empty():
    return
  var message: String = ""
  match _selected_action:
    GameConstants.ACTION_EXAMINE:
      message = object.examine()
    GameConstants.ACTION_USE:
      message = object.use()
    GameConstants.ACTION_TAKE:
      message = object.take()
    GameConstants.ACTION_OPEN:
      message = object.open()
    GameConstants.ACTION_CLOSE:
      message = object.close()
    GameConstants.ACTION_CAST_SPELL:
      message = object.cast_spell()
    GameConstants.ACTION_PUSH:
      message = object.push()
    GameConstants.ACTION_PULL:
      message = object.pull()
    GameConstants.ACTION_TALK_TO:
      message = object.talk_to()
    GameConstants.ACTION_GO_TO:
      # A non-navigable object keeps the action Go to selected, so the player can pick another one.
      if not object.is_navigable:
        return
      if object.destination_view == null:
        message = tr("You cannot go there.")
      else:
        navigation_requested.emit(object.destination_view)
  _selected_action = ""
  message_display_requested.emit(message)
