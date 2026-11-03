class_name InteractionManager
extends Node
## Detects the mouse interaction with interactive objects and reports it through signals.

signal hovered_object_changed(object: InteractiveObject)
signal object_clicked(object: InteractiveObject)
signal background_clicked

## Interactive objects under this node are connected at startup. Objects added later anywhere in the tree are connected through node_added.
@export var object_root: Node

var _hovered_object: InteractiveObject = null

func _ready() -> void:
  # With overlapping objects, only the top one (highest z_index, then lowest in the tree) receives the mouse.
  get_viewport().physics_object_picking_sort = true
  get_viewport().physics_object_picking_first_only = true
  if object_root == null:
    push_warning("InteractionManager: object root is not assigned.")
  else:
    _connect_objects_under(object_root)
  get_tree().node_added.connect(_on_node_added)

func _unhandled_input(event: InputEvent) -> void:
  if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed and _hovered_object == null:
    background_clicked.emit()

func _on_object_mouse_entered(object: InteractiveObject) -> void:
  _hovered_object = object
  hovered_object_changed.emit(object)

func _on_object_mouse_exited(object: InteractiveObject) -> void:
  # With overlapping objects, entering the new one can happen before exiting the old one.
  if _hovered_object != object:
    return
  _hovered_object = null
  hovered_object_changed.emit(null)

func _on_object_left_clicked(object: InteractiveObject) -> void:
  object_clicked.emit(object)

func _connect_interactive_object(object: InteractiveObject) -> void:
  if not object.object_mouse_entered.is_connected(_on_object_mouse_entered):
    object.object_mouse_entered.connect(_on_object_mouse_entered)
  if not object.object_mouse_exited.is_connected(_on_object_mouse_exited):
    object.object_mouse_exited.connect(_on_object_mouse_exited)
  if not object.object_left_clicked.is_connected(_on_object_left_clicked):
    object.object_left_clicked.connect(_on_object_left_clicked)

func _connect_objects_under(node: Node) -> void:
  if node is InteractiveObject:
    _connect_interactive_object(node)
  for child in node.get_children():
    _connect_objects_under(child)

func _on_node_added(node: Node) -> void:
  if node is InteractiveObject:
    _connect_interactive_object(node)
