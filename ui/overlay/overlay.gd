class_name Overlay
extends Control
## Shows a page (open book, note...) over the play area and dims the scene. The action bar stays visible.
## A click outside the page or Esc closes it.

signal closed

@onready var _content: CenterContainer = $Content

func open(page_scene: PackedScene) -> void:
  _clear_content()
  _content.add_child(page_scene.instantiate())
  show()

func close() -> void:
  _clear_content()
  hide()
  closed.emit()

func _clear_content() -> void:
  for child in _content.get_children():
    child.queue_free()

func _gui_input(event: InputEvent) -> void:
  var button: InputEventMouseButton = event as InputEventMouseButton
  if button != null and button.pressed and button.button_index == MOUSE_BUTTON_LEFT:
    close()

func _unhandled_input(event: InputEvent) -> void:
  if visible and event.is_action_pressed("ui_cancel"):
    get_viewport().set_input_as_handled()
    close()
