class_name NavigationManager
extends Node

var current_view: Node2D = null
var view_history: Array[Node2D] = []

func change_view(target_view: Node2D) -> void:
  if target_view == null:
    push_warning("NavigationManager: destination view not found.")
    return
  if current_view == target_view:
    return
  if current_view != null:
    view_history.append(current_view)
    current_view.hide()
  current_view = target_view
  current_view.show()

func go_back() -> String:
  if view_history.is_empty():
    return tr("You cannot go back.")
  var previous_view: Node2D = view_history.pop_back()
  if current_view != null:
    current_view.hide()
  current_view = previous_view
  current_view.show()
  return ""

func initialize(initial_view: Node2D) -> void:
  if initial_view == null:
    push_warning("NavigationManager: initial view is not assigned.")
    return
  current_view = initial_view
  current_view.show()
