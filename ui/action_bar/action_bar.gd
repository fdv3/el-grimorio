class_name ActionBar
extends Control
## Root of the game UI. It re-emits its panels' signals, so Main only connects to this node.

signal action_selected(action_id: String)
signal go_back_requested
signal item_clicked(item: Item)
signal hovered_item_changed(item: Item)

## Colors of the message bar. Messages mark names with [object], [item] and [spell], and results with [result].
@export var object_name_color: Color = Color("5cc8ff")
@export var item_name_color: Color = Color("8be04e")
@export var spell_name_color: Color = Color("ff7a3d")
@export var result_text_color: Color = Color("e8d8a8")

@onready var message_label: RichTextLabel = %MessageLabel
@onready var navigation_panel: NavigationPanel = %NavigationPanel
@onready var action_panel: ActionPanel = %ActionPanel
@onready var inventory_panel: InventoryPanel = %InventoryPanel
@onready var hud_panel: HUDPanel = %HUDPanel

var _player_character: PlayerCharacter

func _ready() -> void:
  navigation_panel.action_selected.connect(_on_action_selected)
  navigation_panel.go_back_pressed.connect(_on_go_back_pressed)
  action_panel.action_selected.connect(_on_action_selected)
  hud_panel.spell_selected.connect(_on_spell_selected)
  hud_panel.spell_hovered.connect(_on_spell_hovered)
  inventory_panel.item_selected.connect(_on_inventory_item_selected)
  inventory_panel.item_hovered.connect(_on_inventory_item_hovered)

func _on_spell_selected(spell: Spell) -> void:
  item_clicked.emit(spell)

func _on_spell_hovered(spell: Spell) -> void:
  hovered_item_changed.emit(spell)

func _on_action_selected(action_id: String) -> void:
  action_selected.emit(action_id)

func _on_inventory_item_selected(item: InventoryItem) -> void:
  item_clicked.emit(item)

func _on_inventory_item_hovered(item: InventoryItem) -> void:
  hovered_item_changed.emit(item)

func _on_go_back_pressed() -> void:
  go_back_requested.emit()

func show_message(message: String) -> void:
  message_label.text = _color_tags(message)

func _color_tags(message: String) -> String:
  var colors: Dictionary[String, Color] = {
    GameConstants.NAME_TAG_OBJECT: object_name_color,
    GameConstants.NAME_TAG_ITEM: item_name_color,
    GameConstants.NAME_TAG_SPELL: spell_name_color,
    GameConstants.MESSAGE_TAG_RESULT: result_text_color
  }
  for tag in colors:
    message = message.replace("[%s]" % tag, "[color=#%s]" % colors[tag].to_html(false))
    message = message.replace("[/%s]" % tag, "[/color]")
  return message

func set_player_character(new_player: PlayerCharacter) -> void:
  if _player_character == new_player:
    return
  _player_character = new_player
  inventory_panel.set_player_character(_player_character)
  hud_panel.set_player_character(_player_character)
