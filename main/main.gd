extends Node2D

@onready var interaction_manager: InteractionManager = $InteractionManager
@onready var navigation_manager: NavigationManager = $NavigationManager
@onready var action_manager: ActionManager = $ActionManager
@onready var prison_cell: Node2D = $GameContainer/PrisonCell
@onready var action_bar: ActionBar = $UI/ActionBar
@onready var player_character: PlayerCharacter = $GameContainer/PlayerCharacter

func _ready() -> void:
  var initial_view: Node2D = prison_cell.get_node("ViewBehindBars")
  navigation_manager.initialize(initial_view)
  action_bar.set_player_character(player_character)
  # Connect systems
  action_bar.action_selected.connect(action_manager.select_action)
  action_bar.go_back_requested.connect(_on_go_back_requested)
  interaction_manager.hovered_object_changed.connect(action_manager.set_hovered_object)
  interaction_manager.object_clicked.connect(action_manager.execute_action)
  action_manager.message_display_requested.connect(action_bar.show_message)
  action_manager.navigation_requested.connect(navigation_manager.change_view)

func _on_go_back_requested() -> void:
  action_manager.cancel_action()
  action_bar.show_message(navigation_manager.go_back())

func _unhandled_input(event: InputEvent) -> void:
  if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed and interaction_manager.hovered_object == null:
    action_manager.cancel_action()
