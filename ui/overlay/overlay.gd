class_name Overlay
extends Control
## Shows a page (a note, the options panel...) and dims everything behind it.
## The page is centred on the play area above the action bar, or on the whole overlay with
## center_on_screen. What the overlay covers depends on its anchors where it is instanced:
## in the game it leaves the action bar visible.
## A click outside the page or Esc closes it.

signal closed

## Colour of the background behind the page.
@export var dim_color: Color = Color(0, 0, 0, 0.6)
## Centres the page on the whole overlay instead of on the play area above the action bar.
@export var center_on_screen: bool = false

@onready var _content: CenterContainer = $Content
@onready var _background: ColorRect = $TranslucentBackground

func _ready() -> void:
  _background.color = dim_color
  if center_on_screen:
    _content.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

func open(page_scene: PackedScene) -> Control:
  _clear_content()
  var page: Control = page_scene.instantiate()
  _content.add_child(page)
  show()
  return page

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
