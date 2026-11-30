class_name MenuEyes
extends AnimatedSprite2D
## Eyes at the main menu window, which blink or glow randomly, one after the other.

## Seconds between two animations: minimum (x) and maximum (y).
@export var wait_range: Vector2 = Vector2(5.0, 12.0)
## Chance, from 0 to 1, that an animation is a glow instead of a blink.
@export_range(0.0, 1.0) var glow_chance: float = 0.25

@onready var _timer: Timer = $Timer

func _ready() -> void:
  _timer.timeout.connect(_on_timer_timeout)
  animation_finished.connect(_on_animation_finished)
  _wait()

func _on_timer_timeout() -> void:
  play(&"glow" if randf() < glow_chance else &"blink")

func _on_animation_finished() -> void:
  play(&"open")
  _wait()

func _wait() -> void:
  _timer.start(randf_range(wait_range.x, wait_range.y))
