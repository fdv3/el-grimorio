extends Node
## Fills the window while keeping integer pixel scaling.
##
## With stretch aspect "expand" and scale mode "integer", Godot adapts the base size to the
## window's aspect ratio first and rounds the scale down afterwards, so the rounding leftover
## is shown as black bars. Choosing the scale first and deriving the canvas size from it
## leaves at most a couple of uncovered physical pixels.

var _base_size: Vector2i
var _window_size: Vector2i

func _ready() -> void:
  # Keeps adapting to window resizes even while the game is paused.
  process_mode = Node.PROCESS_MODE_ALWAYS
  _base_size = get_tree().root.content_scale_size
  # Below the base size no integer scale fits: the picture is cropped and stops matching the mouse.
  get_tree().root.min_size = _base_size

## Polled instead of using the root's size_changed signal, which reports changes of the canvas,
## not of the window: when the window shrinks, Godot may drop to a lower scale without
## changing the canvas, and the signal never arrives.
func _process(_delta: float) -> void:
  var window_size: Vector2i = get_tree().root.size
  if window_size != _window_size:
    _window_size = window_size
    _update_content_scale()

func _update_content_scale() -> void:
  var window: Window = get_tree().root
  @warning_ignore("integer_division")
  var scale: int = maxi(1, mini(window.size.x / _base_size.x, window.size.y / _base_size.y))
  # Even sizes keep the centre on a whole pixel, so the camera and the frame are not offset by half a pixel.
  @warning_ignore("integer_division")
  window.content_scale_size = (window.size / scale / 2 * 2).max(_base_size)
