extends Node2D

@onready var interaction_manager: InteractionManager = $InteractionManager

func _unhandled_input(event: InputEvent) -> void:
  if event is InputEventMouseButton:
    if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
      if interaction_manager.hovered_object == null:
        interaction_manager.cancel_action()
