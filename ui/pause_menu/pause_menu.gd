class_name PauseMenu
extends Node
## Space or P pauses and resumes the game, showing the pause page in the overlay.

## Shown in the overlay while the game is paused.
@export var page: PackedScene
@export var overlay: Overlay

func _ready() -> void:
  overlay.closed.connect(_on_overlay_closed)

## _input() gets the key before the buttons do. Space also presses the focused button,
## so if it were read later, a verb that was just clicked would take it.
func _input(event: InputEvent) -> void:
  if not event.is_action_pressed("pause"):
    return
  get_viewport().set_input_as_handled()
  if overlay.visible:
    overlay.close()
  else:
    get_tree().paused = true
    var options: OptionsMenu = overlay.open(page)
    options.show_main_menu_button()

func _on_overlay_closed() -> void:
  get_tree().paused = false
