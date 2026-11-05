class_name NavigationPanel
extends PanelContainer

signal action_selected(action_id: String)
signal go_back_pressed

@onready var go_to_button: Button = %GoToButton
@onready var go_back_button: Button = %GoBackButton

func _ready() -> void:
  go_to_button.pressed.connect(_on_go_to_button_pressed)
  go_back_button.pressed.connect(_on_go_back_button_pressed)

func _on_go_to_button_pressed() -> void:
  action_selected.emit(GameConstants.ACTION_GO_TO)

func _on_go_back_button_pressed() -> void:
  go_back_pressed.emit()
