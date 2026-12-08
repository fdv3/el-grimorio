class_name NavigationManager
extends Node

## Emitted when change_view() shows a view. Not when going back: returning is never a first visit.
signal view_entered(view: View)
## Emitted when the view shown belongs to a different location from the last one, also at the start and when going back.
signal location_entered(location: Location)

## Node whose children are the locations, so change_location() can find them by name.
@export var location_root: Node

var _current_view: View = null
var _view_history: Array[View] = []
var _current_location: Location = null

func change_view(target_view: View) -> void:
  if target_view == null:
    push_warning("NavigationManager: destination view not found.")
    return
  if _current_view == target_view:
    return
  if _current_view != null:
    _view_history.append(_current_view)
    _current_view.hide()
  _show(target_view)
  view_entered.emit(_current_view)

func go_back() -> String:
  if _current_view != null and not _current_view.go_back_text_key.is_empty():
    return tr(_current_view.go_back_text_key)
  if _view_history.is_empty():
    return tr("You cannot go back.")
  var previous_view: View = _view_history.pop_back()
  if _current_view != null:
    _current_view.hide()
  _show(previous_view)
  return ""

func initialize(initial_view: View) -> void:
  if initial_view == null:
    push_warning("NavigationManager: initial view is not assigned.")
    return
  _show(initial_view)

func change_location(location_name: String) -> void:
  var location := location_root.get_node_or_null(location_name) as Location
  if location == null:
    push_warning("NavigationManager: location '%s' not found." % location_name)
    return
  change_view(location.default_view)

func _show(view: View) -> void:
  _current_view = view
  _current_view.show()
  var location := view.get_parent() as Location
  if location != _current_location:
    _current_location = location
    location_entered.emit(location)
