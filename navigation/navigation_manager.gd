class_name NavigationManager
extends Node

## Emitted when change_view() shows a view. Not when going back: returning is never a first visit.
signal view_entered(view: View)

## Node whose children are the locations, so change_location() can find them by name.
@export var location_root: Node

var _current_view: View = null
var _view_history: Array[View] = []

func change_view(target_view: View) -> void:
  if target_view == null:
    push_warning("NavigationManager: destination view not found.")
    return
  if _current_view == target_view:
    return
  if _current_view != null:
    _view_history.append(_current_view)
    _current_view.hide()
  _current_view = target_view
  _current_view.show()
  view_entered.emit(_current_view)

func go_back() -> String:
  if _current_view != null and not _current_view.go_back_text_key.is_empty():
    return tr(_current_view.go_back_text_key)
  if _view_history.is_empty():
    return tr("You cannot go back.")
  var previous_view: View = _view_history.pop_back()
  if _current_view != null:
    _current_view.hide()
  _current_view = previous_view
  _current_view.show()
  return ""

func initialize(initial_view: View) -> void:
  if initial_view == null:
    push_warning("NavigationManager: initial view is not assigned.")
    return
  _current_view = initial_view
  _current_view.show()

func change_location(location_name: String) -> void:
  var location := location_root.get_node_or_null(location_name) as Location
  if location == null:
    push_warning("NavigationManager: location '%s' not found." % location_name)
    return
  change_view(location.default_view)
