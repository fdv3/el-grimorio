class_name InteractionManager
extends Node

@onready var action_bar: ActionBar = get_node("../UI/ActionBar")
@onready var navigation_manager: NavigationManager = get_node("../NavigationManager")

var hovered_object: InteractiveObject = null
var selected_action: String = ""

func _ready() -> void:
  _connect_objects_in_view(get_node("../GameContainer"))
  get_tree().node_added.connect(_on_node_added)

func _on_object_mouse_entered(object: InteractiveObject) -> void:
  hovered_object = object
  _update_message()

func _on_object_mouse_exited(object: InteractiveObject) -> void:
  if hovered_object == object:
    hovered_object = null
  _update_message()

func _on_object_left_clicked(object: InteractiveObject) -> void:
  if selected_action.is_empty():
    return
  var result: String = ""
  match selected_action:
    GameConstants.ACTION_EXAMINE:
      result = object.examine()
    GameConstants.ACTION_USE:
      result = object.use()
    GameConstants.ACTION_TAKE:
      result = object.take()
    GameConstants.ACTION_OPEN:
      result = object.open()
    GameConstants.ACTION_CLOSE:
      result = object.close()
    GameConstants.ACTION_CAST_SPELL:
      result = object.cast_spell()
    GameConstants.ACTION_PUSH:
      result = object.push()
    GameConstants.ACTION_PULL:
      result = object.pull()
    GameConstants.ACTION_TALK_TO:
      result = object.talk_to()
    GameConstants.ACTION_GO_TO:
      if not object.is_navigable:
        return
      result = object.go_to(navigation_manager)
  selected_action = ""
  action_bar.show_message(result) # Result is already translated.

func _on_action_bar_action_selected(action_id: String) -> void:
  if action_id == GameConstants.ACTION_GO_BACK:
    cancel_action()
    var result: String = navigation_manager.go_back()
    action_bar.show_message(result)
    return
  selected_action = action_id
  _update_message()

func _update_message() -> void:
  if not selected_action.is_empty():
    var action_name: String = tr(GameConstants.ACTION_NAMES.get(selected_action, ""))
    if hovered_object != null:
      if selected_action == GameConstants.ACTION_GO_TO and not hovered_object.is_navigable:
        action_bar.show_message(action_name)
        return
      action_bar.show_message(action_name + " " + tr(hovered_object.object_name))
    else:
      action_bar.show_message(action_name)
  elif hovered_object != null:
    action_bar.show_message(tr(hovered_object.object_name))
  else:
    action_bar.show_message("")

func cancel_action() -> void:
  selected_action = ""
  action_bar.show_message("")

func _connect_interactive_object(object: InteractiveObject) -> void:
  if not object.object_mouse_entered.is_connected(_on_object_mouse_entered):
    object.object_mouse_entered.connect(_on_object_mouse_entered)
  if not object.object_mouse_exited.is_connected(_on_object_mouse_exited):
    object.object_mouse_exited.connect(_on_object_mouse_exited)
  if not object.object_left_clicked.is_connected(_on_object_left_clicked):
    object.object_left_clicked.connect(_on_object_left_clicked)

func _connect_objects_in_view(node: Node) -> void:
  if node is InteractiveObject:
    _connect_interactive_object(node)
  for child in node.get_children():
    _connect_objects_in_view(child)

func _on_node_added(node: Node) -> void:
  if node is InteractiveObject:
    _connect_interactive_object(node)
