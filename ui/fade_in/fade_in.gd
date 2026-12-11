class_name FadeIn
extends ColorRect

## Seconds the screen takes to clear from black when the scene starts.
@export var duration := 1.5

func _ready() -> void:
  var tween := create_tween()
  tween.tween_property(self, "modulate:a", 0.0, duration)
  tween.tween_callback(queue_free)
