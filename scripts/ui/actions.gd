class_name ActionsPanel
extends Control

signal action_selected(action_id: String)

@onready var examine_button: Button = $ActionGrid/ExamineButton
@onready var use_button: Button = $ActionGrid/UseButton
@onready var take_button: Button = $ActionGrid/TakeButton
@onready var cast_spell_button: Button = $ActionGrid/CastSpellButton
@onready var open_button: Button = $ActionGrid/OpenButton
@onready var close_button: Button = $ActionGrid/CloseButton
@onready var push_button: Button = $ActionGrid/PushButton
@onready var pull_button: Button = $ActionGrid/PullButton
@onready var talk_button: Button = $ActionGrid/TalkButton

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

func _on_action_button_pressed(action_id: String) -> void:
  action_selected.emit(action_id)
