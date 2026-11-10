class_name NavigationManager
extends Node

var _current_view: Node2D = null
var _view_history: Array[Node2D] = []

func change_view(target_view: Node2D) -> void:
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

func go_back() -> String:
  var view: View = _current_view as View
  if view != null and not view.go_back_text_key.is_empty():
    return tr(view.go_back_text_key)
  if _view_history.is_empty():
    return tr("You cannot go back.")
  var previous_view: Node2D = _view_history.pop_back()
  if _current_view != null:
    _current_view.hide()
  _current_view = previous_view
  _current_view.show()
  return ""

func initialize(initial_view: Node2D) -> void:
  if initial_view == null:
    push_warning("NavigationManager: initial view is not assigned.")
    return
  _current_view = initial_view
  _current_view.show()
