class_name Intro
extends Control

## Assigned in the Inspector.
@export var game_scene: PackedScene
## Seconds the wake-up message takes to fade in and out.
@export var message_fade_time := 2.5
## Seconds the wake-up message stays fully visible.
@export var message_hold_time := 4.0

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var wake_label: Label = $WakeLabel

func _ready() -> void:
  # unbind(1) drops the animation name, which is passed by animation_finished and _show_wake_message() does not expect.
  animation_player.animation_finished.connect(_show_wake_message.unbind(1))

func _show_wake_message() -> void:
  var tween := create_tween()
  tween.tween_property(wake_label, "modulate:a", 1.0, message_fade_time)
  tween.tween_interval(message_hold_time)
  tween.tween_property(wake_label, "modulate:a", 0.0, message_fade_time)
  tween.tween_callback(_start_game)

func _unhandled_input(event: InputEvent) -> void:
  var mouse_event := event as InputEventMouseButton
  var clicked := mouse_event != null and mouse_event.pressed and mouse_event.button_index == MOUSE_BUTTON_LEFT
  if clicked or event.is_action_pressed("ui_cancel") or event.is_action_pressed("pause"):
    _start_game()

func _start_game() -> void:
  # The scene only changes at the end of the frame; ignore further skips until then.
  set_process_unhandled_input(false)
  get_tree().change_scene_to_packed(game_scene)
