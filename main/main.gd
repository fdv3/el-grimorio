extends Node2D

@onready var interaction_manager: InteractionManager = $InteractionManager
@onready var navigation_manager: NavigationManager = $NavigationManager
@onready var action_manager: ActionManager = $ActionManager
@onready var current_location: Location = $Locations/PrisonCell
@onready var action_bar: ActionBar = %ActionBar
@onready var player_character: PlayerCharacter = $PlayerCharacter
@onready var overlay: Overlay = %Overlay

func _ready() -> void:
  navigation_manager.initialize(current_location.default_view)
  action_bar.set_player_character(player_character)
  action_manager.set_player_character(player_character)
  # Connect systems
  action_bar.action_selected.connect(action_manager.select_action)
  action_bar.go_back_requested.connect(_on_go_back_requested)
  action_bar.hovered_item_changed.connect(action_manager.set_hovered_item)
  action_bar.item_clicked.connect(action_manager.execute_action_on_item)
  interaction_manager.hovered_object_changed.connect(action_manager.set_hovered_object)
  interaction_manager.object_clicked.connect(action_manager.execute_action)
  interaction_manager.background_clicked.connect(action_manager.cancel_action)
  action_manager.message_display_requested.connect(action_bar.show_message)
  action_manager.navigation_requested.connect(navigation_manager.change_view)
  action_manager.page_requested.connect(overlay.open)
  action_manager.page_close_requested.connect(overlay.close)
  action_manager.grimoire_opened.connect(action_bar.show_grimoire)
  action_manager.grimoire_closed.connect(action_bar.hide_grimoire)
  action_manager.location_requested.connect(navigation_manager.change_location)
  navigation_manager.view_entered.connect(action_manager.enter_view)
  overlay.closed.connect(action_manager.clear_open_page)
  player_character.humanity_changed.connect(_on_humanity_changed)
  _on_humanity_changed()

func _on_go_back_requested() -> void:
  action_manager.show_result(navigation_manager.go_back())

func _on_humanity_changed() -> void:
  get_tree().set_group(GameConstants.GROUP_CORRUPTION, "corruption_level", player_character.get_corruption_level())
