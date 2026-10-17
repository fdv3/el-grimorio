class_name InteractiveObject extends Area2D

signal object_mouse_entered(object: InteractiveObject)
signal object_mouse_exited(object: InteractiveObject)
signal object_right_clicked(object: InteractiveObject)

@export var object_name: String = ""
@export var is_active: bool = true:
  set(value):
    is_active = value
    input_pickable = value
@export var examine_text_key: String = ""
@export var use_text_key: String = ""
@export var take_text_key: String = ""
@export var open_text_key: String = ""
@export var close_text_key: String = ""
@export var cast_spell_text_key: String = ""

func examine() -> String:
  if examine_text_key.is_empty():
    return tr("There is nothing remarkable about this object.")
  return tr(examine_text_key)

func use() -> String:
  if use_text_key.is_empty():
    return tr("You cannot do that with this object.")
  return tr(use_text_key)

func take() -> String:
  if take_text_key.is_empty():
    return tr("You cannot take this object.")
  return tr(take_text_key)

func open() -> String:
  if open_text_key.is_empty():
    return tr("You cannot open this object.")
  return tr(open_text_key)

func close() -> String:
  if close_text_key.is_empty():
    return tr("You cannot close this object.")
  return tr(close_text_key)

func cast_spell() -> String:
  if cast_spell_text_key.is_empty():
    return tr("You cannot do that with this object.")
  return tr(cast_spell_text_key)

func _on_mouse_entered() -> void:
  object_mouse_entered.emit(self)
  print("Ratón sobre: ", object_name)

func _on_mouse_exited() -> void:
  object_mouse_exited.emit(self)
  print("Ratón fuera de: ", object_name)

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
  if event is InputEventMouseButton:
    if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
      print("Clic derecho sobre: ", object_name)
      object_right_clicked.emit(self)
