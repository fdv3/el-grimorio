class_name InteractiveObject
extends Area2D

signal object_mouse_entered(object: InteractiveObject)
signal object_mouse_exited(object: InteractiveObject)
signal object_left_clicked(object: InteractiveObject)

@export var object_name: String = ""
@export var is_active: bool = true:
  set(value):
    is_active = value
    input_pickable = value
@export var inventory_icon: Texture2D
@export var examine_text_key: String = ""
@export var use_text_key: String = ""
@export var take_text_key: String = ""
@export var open_text_key: String = ""
@export var close_text_key: String = ""
@export var cast_spell_text_key: String = ""
@export var push_text_key: String = ""
@export var pull_text_key: String = ""
@export var talk_to_text_key: String = ""
@export var is_navigable: bool = false
@export var destination_view: Node2D

func _ready() -> void:
  if not mouse_entered.is_connected(_on_mouse_entered):
    mouse_entered.connect(_on_mouse_entered)
  if not mouse_exited.is_connected(_on_mouse_exited):
    mouse_exited.connect(_on_mouse_exited)
  if not input_event.is_connected(_on_input_event):
    input_event.connect(_on_input_event)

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

func push() -> String:
  if push_text_key.is_empty():
    return tr("You cannot push this object.")
  return tr(push_text_key)

func pull() -> String:
  if pull_text_key.is_empty():
    return tr("You cannot pull this object.")
  return tr(pull_text_key)

func talk_to() -> String:
  if talk_to_text_key.is_empty():
    return tr("You cannot talk to this object.")
  return tr(talk_to_text_key)

func go_to(navigation_manager: NavigationManager) -> String:
  if not is_navigable or destination_view == null:
    return tr("You cannot go there.")
  navigation_manager.change_view(destination_view)
  return ""

func _on_mouse_entered() -> void:
  object_mouse_entered.emit(self)
  print("Ratón sobre: ", object_name)

func _on_mouse_exited() -> void:
  object_mouse_exited.emit(self)
  print("Ratón fuera de: ", object_name)

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
  if event is InputEventMouseButton:
    if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
      print("Clic sobre: ", object_name)
      object_left_clicked.emit(self)
      get_viewport().set_input_as_handled() # Sets the input as handled to avoid it is propagated to the nodes above.

func is_inventory_item() -> bool:
  return inventory_icon != null
