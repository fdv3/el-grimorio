class_name NavigationPanel
extends Control

signal navigation_requested(action_id: String)

@onready var go_to_button: Button = $GoToButton
@onready var go_back_button: Button = $GoBackButton

func _ready() -> void:
  go_to_button.pressed.connect(_on_navigation_button_pressed.bind(GameConstants.ACTION_GO_TO))
  go_back_button.pressed.connect(_on_navigation_button_pressed.bind(GameConstants.ACTION_GO_BACK))

func _on_navigation_button_pressed(action_id: String) -> void:
  navigation_requested.emit(action_id)
