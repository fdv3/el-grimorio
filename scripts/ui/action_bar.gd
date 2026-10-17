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
var selected_action: String = ""

const ACTION_EXAMINE := "examine"
const ACTION_USE := "use"
const ACTION_TAKE := "take"
const ACTION_OPEN := "open"
const ACTION_CLOSE := "close"
const ACTION_CAST_SPELL := "cast_spell"
const ACTION_PUSH := "push"
const ACTION_PULL := "pull"
const ACTION_TALK := "talk_to"

func _ready() -> void:
  examine_button.pressed.connect(_on_action_button_pressed.bind(ACTION_EXAMINE))
  use_button.pressed.connect(_on_action_button_pressed.bind(ACTION_USE))
  take_button.pressed.connect(_on_action_button_pressed.bind(ACTION_TAKE))
  cast_spell_button.pressed.connect(_on_action_button_pressed.bind(ACTION_CAST_SPELL))
  open_button.pressed.connect(_on_action_button_pressed.bind(ACTION_OPEN))
  close_button.pressed.connect(_on_action_button_pressed.bind(ACTION_CLOSE))
  push_button.pressed.connect(_on_action_button_pressed.bind(ACTION_PUSH))
  pull_button.pressed.connect(_on_action_button_pressed.bind(ACTION_PULL))
  talk_button.pressed.connect(_on_action_button_pressed.bind(ACTION_TALK))

func _on_action_button_pressed(action_id: String) -> void:
  selected_action = action_id
  print("Acción seleccionada: ", action_id)
  action_selected.emit(action_id)
