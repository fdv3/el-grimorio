class_name Intro
extends Control

## Assigned in the Inspector.
@export var game_scene: PackedScene

@onready var video: VideoStreamPlayer = $Video

func _ready() -> void:
  video.finished.connect(_start_game)

func _unhandled_input(event: InputEvent) -> void:
  var mouse_event := event as InputEventMouseButton
  var clicked := mouse_event != null and mouse_event.pressed and mouse_event.button_index == MOUSE_BUTTON_LEFT
  if clicked or event.is_action_pressed("ui_cancel") or event.is_action_pressed("pause"):
    _start_game()

func _start_game() -> void:
  # The scene only changes at the end of the frame; ignore further skips until then.
  set_process_unhandled_input(false)
  get_tree().change_scene_to_packed(game_scene)
