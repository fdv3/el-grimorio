class_name FixedCamera
extends Camera2D
## Camera2D reapplies its scroll every frame, which makes Godot redraw the screen even when
## nothing changes. This camera never moves and its scroll only depends on the canvas size,
## so it is only updated when that changes.

func _ready() -> void:
  process_mode = Node.PROCESS_MODE_DISABLED
  get_viewport().size_changed.connect(force_update_scroll)
