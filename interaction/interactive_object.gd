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
@export var give_text_key: String = ""
@export var push_text_key: String = ""
@export var pull_text_key: String = ""
@export var talk_to_text_key: String = ""
@export var is_navigable: bool = false
@export var destination_view: Node2D
## Fills the clickable area with this color, so objects without art are visible. Transparent draws nothing.
@export var placeholder_color: Color = Color(0, 0, 0, 0)

func _ready() -> void:
  mouse_entered.connect(_on_mouse_entered)
  mouse_exited.connect(_on_mouse_exited)
  input_event.connect(_on_input_event)

func _draw() -> void:
  if placeholder_color.a == 0.0:
    return
  for child in get_children():
    var area := child as CollisionPolygon2D
    if area != null:
      draw_set_transform_matrix(area.transform)
      draw_colored_polygon(area.polygon, placeholder_color)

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

func give() -> String:
  if give_text_key.is_empty():
    return tr("You cannot give anything to this object.")
  return tr(give_text_key)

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

func _on_mouse_entered() -> void:
  object_mouse_entered.emit(self)

func _on_mouse_exited() -> void:
  object_mouse_exited.emit(self)

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
  if event is InputEventMouseButton:
    if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
      object_left_clicked.emit(self)
      get_viewport().set_input_as_handled() # Does not stop _unhandled_input() handlers: they run earlier and have already received this click.

func is_inventory_item() -> bool:
  return inventory_icon != null

## Returns why [param item] has no effect on this object, or an empty string if it has one.
## Separate from receive_item() so the essence (in case of a spell) can be checked before the effect is applied.
func get_item_rejection(_item: Item) -> String:
  return tr("Nothing happens.")

## Applies the effect of [param item]. Only called when get_item_rejection() returned an empty string.
func receive_item(_item: Item) -> String:
  return ""
