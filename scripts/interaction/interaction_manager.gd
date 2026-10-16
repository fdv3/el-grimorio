extends Node

var hovered_object: InteractiveObject = null

func _on_object_mouse_entered(object: InteractiveObject) -> void:
  hovered_object = object
  print("Objeto seleccionado: ", object.object_name)

func _on_object_mouse_exited(object: InteractiveObject) -> void:
  if hovered_object == object:
    hovered_object = null
  print("Cursor fuera de: ", object.object_name)
  print("Objeto actualmente seleccionado: ",
    hovered_object.object_name if hovered_object != null else "ninguno")

func _on_object_right_clicked(object: InteractiveObject) -> void:
  print("Clic derecho recibido por el gestor: ", object.object_name)
