class_name Glint
extends AnimatedSprite2D
## Small star that flashes now and then, to hint at something shiny.

## Seconds between flashes: minimum (x) and maximum (y).
@export var wait_range: Vector2 = Vector2(2.0, 5.0)

@onready var _timer: Timer = $Timer

func _ready() -> void:
  _timer.timeout.connect(play)
  animation_finished.connect(_wait)
  _wait()

func _wait() -> void:
  _timer.start(randf_range(wait_range.x, wait_range.y))
