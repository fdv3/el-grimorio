extends Node

func _ready() -> void:
  print("TestRunner iniciado")
  var interactive_object := get_parent() as InteractiveObject
  print(interactive_object.examine())
  print(interactive_object.use())
  print(interactive_object.cast_spell())
