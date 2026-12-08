@tool
class_name Location
extends Node2D
## Base class for game locations. Each location configures its own views and objects, so whoever loads it does not need to know its internal nodes.

## Part of the 640 × 360 frame covered by the action bar (90 px high, see ActionBar).
const _ACTION_BAR_AREA := Rect2(0, 270, 640, 90)
const _GUIDE_COLOR := Color(1, 0, 0, 0.3)

## View shown when entering this location if no other view is requested.
@export var default_view: View
## Sound that loops while the player is in this location. Empty: silence.
@export var ambience: AudioStream

func _ready() -> void:
  if Engine.is_editor_hint():
    _add_action_bar_guide()

## Drawn by a child with the maximum z_index so that it stays on top of backgrounds and objects.
## The child has no owner, so it is neither saved in the scene nor shown in the Scene dock.
func _add_action_bar_guide() -> void:
  var guide := Node2D.new()
  guide.z_index = RenderingServer.CANVAS_ITEM_Z_MAX
  guide.draw.connect(_draw_guide.bind(guide))
  add_child(guide)

func _draw_guide(guide: Node2D) -> void:
  guide.draw_rect(_ACTION_BAR_AREA, _GUIDE_COLOR)
