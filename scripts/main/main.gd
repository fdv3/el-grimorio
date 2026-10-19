extends Node2D

@onready var interaction_manager: InteractionManager = $InteractionManager
@onready var navigation_manager: NavigationManager = $NavigationManager
@onready var prison_cell: Node2D = $GameContainer/PrisonCell

func _ready() -> void:
  var initial_view: Node2D = prison_cell.get_node("ViewBehindBars")
  navigation_manager.initialize(initial_view)

func _unhandled_input(event: InputEvent) -> void:
  if event is InputEventMouseButton:
    if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
      if interaction_manager.hovered_object == null:
        interaction_manager.cancel_action()
