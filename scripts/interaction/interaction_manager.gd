extends Node

@onready var action_bar: Control = get_node("../UI/ActionBar")
var hovered_object: InteractiveObject = null

func _on_object_mouse_entered(object: InteractiveObject) -> void:
  hovered_object = object
  print("InteractionManager: Objeto seleccionado: ", object.object_name)

func _on_object_mouse_exited(object: InteractiveObject) -> void:
  if hovered_object == object:
    hovered_object = null
  print("InteractionManager: Cursor fuera de: ", object.object_name)
  print("InteractionManager: Objeto actualmente seleccionado: ",
  hovered_object.object_name if hovered_object != null else "ninguno")

func _on_object_left_clicked(object: InteractiveObject) -> void:
  print("InteractionManager: Clic recibido por el gestor: ", object.object_name)

func _on_action_bar_action_selected(action_id: String) -> void:
  print("InteractionManager: recibe la acción: ", action_id)
  if hovered_object == null:
    return
  match action_id:
    "examine":
      print(hovered_object.examine())
    "use":
      print(hovered_object.use())
    "take":
      print(hovered_object.take())
    "open":
      print(hovered_object.open())
    "close":
      print(hovered_object.close())
    "cast_spell":
      print(hovered_object.cast_spell())
    "push":
      print(hovered_object.push())
    "pull":
      print(hovered_object.pull())
    "talk_to":
      print(hovered_object.talk_to())
