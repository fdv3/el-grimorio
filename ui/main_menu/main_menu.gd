class_name MainMenu
extends Control

## Assigned in the Inspector so that the script does not have hardcoded paths.
@export var game_scene: PackedScene
## Shown in the overlay when Options is pressed.
@export var options_page: PackedScene

@onready var play_button: Button = %PlayButton
@onready var quit_button: Button = %QuitButton
@onready var options_button: Button = %OptionsButton
@onready var overlay: Overlay = %Overlay
@onready var music: AudioStreamPlayer = $Music
@onready var music_delay: Timer = $Music/MusicDelay

func _ready() -> void:
  play_button.pressed.connect(_on_play_button_pressed)
  quit_button.pressed.connect(_on_quit_button_pressed)
  options_button.pressed.connect(_on_options_button_pressed)
  music_delay.timeout.connect(music.play)

func _on_play_button_pressed() -> void:
  get_tree().change_scene_to_packed(game_scene)

func _on_quit_button_pressed() -> void:
  get_tree().quit()

func _on_options_button_pressed() -> void:
  overlay.open(options_page)
