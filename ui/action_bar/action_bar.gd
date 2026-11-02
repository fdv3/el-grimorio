class_name ActionBar
extends Control
## Root of the game UI. It re-emits its panels' signals, so Main only connects to this node.

signal action_selected(action_id: String)
signal go_back_requested

@onready var message_label: Label = %MessageLabel
@onready var navigation_panel: NavigationPanel = %NavigationPanel
@onready var action_panel: ActionPanel = %ActionPanel
@onready var inventory_panel: InventoryPanel = %InventoryPanel
@onready var hud_panel: HUDPanel = %HUDPanel

var _player_character: PlayerCharacter

func _ready() -> void:
  navigation_panel.action_selected.connect(_on_action_selected)
  navigation_panel.go_back_pressed.connect(_on_go_back_pressed)
  action_panel.action_selected.connect(_on_action_selected)

func _on_action_selected(action_id: String) -> void:
  action_selected.emit(action_id)

func _on_go_back_pressed() -> void:
  go_back_requested.emit()

func show_message(message: String) -> void:
  message_label.text = message

func set_player_character(new_player: PlayerCharacter) -> void:
  if _player_character == new_player:
    return
  _player_character = new_player
  inventory_panel.set_player_character(_player_character)
  hud_panel.set_player_character(_player_character)
  if _player_character != null:
    _player_character.selected_inventory_item_id = ""
