class_name ActionBar
extends Control

signal action_selected(action_id: String)

@onready var examine_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/ExamineButton
@onready var use_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/UseButton
@onready var take_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/TakeButton
@onready var cast_spell_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/CastSpellButton
@onready var open_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/OpenButton
@onready var close_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/CloseButton
@onready var push_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/PushButton
@onready var pull_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/PullButton
@onready var talk_button: Button = $Layout/BottomBar/BottomPanel/Actions/ActionGrid/TalkButton
@onready var go_to_button: Button = $Layout/BottomBar/BottomPanel/Navigation/GoToButton
@onready var go_back_button: Button = $Layout/BottomBar/BottomPanel/Navigation/GoBackButton
@onready var message_label: Label = $Layout/MessageBar/MessageLabel
var selected_action: String = ""

func _ready() -> void:
  examine_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_EXAMINE))
  use_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_USE))
  take_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_TAKE))
  cast_spell_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_CAST_SPELL))
  open_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_OPEN))
  close_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_CLOSE))
  push_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_PUSH))
  pull_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_PULL))
  talk_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_TALK_TO))
  go_to_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_GO_TO))
  go_back_button.pressed.connect(_on_action_button_pressed.bind(GameConstants.ACTION_GO_BACK))

func _on_action_button_pressed(action_id: String) -> void:
  selected_action = action_id
  print("Acción seleccionada: ", action_id)
  action_selected.emit(action_id)

func show_message(message: String) -> void:
  message_label.text = message
