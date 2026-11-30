class_name LampFlicker
extends TextureRect
## Lamp-off image of the main menu: randomly, the lamp flickers, goes out for a moment and comes back.

## Seconds between two blackouts: minimum (x) and maximum (y).
@export var wait_range: Vector2 = Vector2(20.0, 40.0)
## Seconds the room stays dark.
@export var dark_time: float = 0.5

@onready var _timer: Timer = $Timer

func _ready() -> void:
  while true:
    await _wait(randf_range(wait_range.x, wait_range.y))
    await _flicker()
    show()
    await _wait(dark_time)
    await _flicker()
    hide()

## Switches the lamp a few times, quickly, like a failing filament. It ends as it started.
func _flicker() -> void:
  for _i in randi_range(1, 3):
    visible = not visible
    await _wait(randf_range(0.04, 0.12))
    visible = not visible
    await _wait(randf_range(0.04, 0.12))

func _wait(seconds: float) -> void:
  _timer.start(seconds)
  await _timer.timeout
