class_name MainMenuButton
extends Button
## Leaves the game and goes back to the main menu.

func _ready() -> void:
  pressed.connect(_on_pressed)

func _on_pressed() -> void:
  # The pause is kept when the scene changes, so the main menu would load frozen.
  get_tree().paused = false
  # The game starts on the main menu, so the project's main scene is the way back to it.
  # A PackedScene export would load the main menu along with this button, which the main
  # menu itself loads: a loop that Godot cannot resolve.
  get_tree().change_scene_to_file(ProjectSettings.get_setting("application/run/main_scene"))
