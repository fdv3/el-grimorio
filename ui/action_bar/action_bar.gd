class_name ActionBar
extends Control

signal action_selected(action_id: String)

@onready var message_label: Label = $Layout/MessageBar/MessageLabel
@onready var navigation_panel: NavigationPanel = $Layout/BottomBar/BottomPanel/Navigation
@onready var actions_panel: ActionPanel = $Layout/BottomBar/BottomPanel/Actions
@onready var inventory_panel: InventoryPanel = $Layout/BottomBar/BottomPanel/Inventory
@onready var hud_panel: HUDPanel = $Layout/BottomBar/BottomPanel/HUD

var player_character: PlayerCharacter

func _ready() -> void:
  navigation_panel.navigation_requested.connect(_on_action_button_pressed)
  actions_panel.action_selected.connect(_on_action_button_pressed)

func _on_action_button_pressed(action_id: String) -> void:
  action_selected.emit(action_id)

func show_message(message: String) -> void:
  message_label.text = message

func set_player_character(new_player: PlayerCharacter) -> void:
  if player_character == new_player:
    return
  player_character = new_player
  inventory_panel.set_player_character(player_character)
  hud_panel.set_player_character(player_character)
  if player_character != null:
    player_character.selected_inventory_item_id = ""
