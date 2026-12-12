class_name FadeIn
extends ColorRect
## Black screen that starts the game: shows the wake-up message, then clears.

## Seconds the screen takes to clear from black.
@export var duration := 1.5
## Seconds the wake-up message takes to fade in and out.
@export var message_fade_time := 2.0
## Seconds the wake-up message stays fully visible.
@export var message_hold_time := 3.5

@onready var wake_label: Label = $WakeLabel

var _tween: Tween

func _ready() -> void:
  _tween = create_tween()
  _tween.tween_property(wake_label, "modulate:a", 1.0, message_fade_time)
  _tween.tween_interval(message_hold_time)
  _tween.tween_property(wake_label, "modulate:a", 0.0, message_fade_time)
  _tween.tween_property(self, "modulate:a", 0.0, duration)
  _tween.tween_callback(queue_free)

func _gui_input(event: InputEvent) -> void:
  var mouse_event := event as InputEventMouseButton
  if mouse_event != null and mouse_event.pressed and mouse_event.button_index == MOUSE_BUTTON_LEFT:
    _skip()

func _unhandled_input(event: InputEvent) -> void:
  if event.is_action_pressed("ui_cancel"):
    _skip()

## Speeds up the rest instead of cutting it, so the screen still clears smoothly.
func _skip() -> void:
  _tween.set_speed_scale(10.0)
