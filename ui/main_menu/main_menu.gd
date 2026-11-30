class_name MainMenu
extends Control

## Assigned in the Inspector so that the script does not have hardcoded paths.
@export var game_scene: PackedScene

@onready var play_button: Button = %PlayButton
@onready var quit_button: Button = %QuitButton

func _ready() -> void:
  play_button.pressed.connect(_on_play_button_pressed)
  quit_button.pressed.connect(_on_quit_button_pressed)

func _on_play_button_pressed() -> void:
  get_tree().change_scene_to_packed(game_scene)

func _on_quit_button_pressed() -> void:
  get_tree().quit()
