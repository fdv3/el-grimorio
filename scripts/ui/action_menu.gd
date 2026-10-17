extends Control

signal action_selected(action_id: String)

@onready var radial_container: Control = $RadialContainer
@onready var action_buttons: Control = $RadialContainer/ActionButtons
@onready var object_image: TextureRect = $RadialContainer/ObjectImage

const ACTION_EXAMINE := "examine"
const ACTION_USE := "use"
const ACTION_TAKE := "take"
const ACTION_OPEN := "open"
const ACTION_CLOSE := "close"
const ACTION_CAST_SPELL := "cast_spell"
const ACTION_LABELS := {
  ACTION_EXAMINE: "Examine",
  ACTION_USE: "Use",
  ACTION_TAKE: "Take",
  ACTION_OPEN: "Open",
  ACTION_CLOSE: "Close",
  ACTION_CAST_SPELL: "Cast spell"
}
const BUTTON_RADIUS := 180.0 # Distance in pixels between the menu center and the center of each button.

func _ready() -> void:
  #hide()
  _create_action_buttons()
  _position_action_buttons()
  _position_object_image()
  print("Número de botones creados: ", action_buttons.get_child_count())
  print("Tamaño de RadialContainer: ", radial_container.size)
  print("Posición de ObjectImage: ", object_image.position)

func _create_action_buttons() -> void:
  for action_id in ACTION_LABELS:
    var button := Button.new()
    button.text = tr(ACTION_LABELS[action_id])
    button.custom_minimum_size = Vector2(150, 48)
    button.set_meta("action_id", action_id)
    button.pressed.connect(_on_action_button_pressed.bind(button)) # connect() sets when the function is executed; bind() prepares de parameters.
    action_buttons.add_child(button)
    print("Acción creada: ", action_id, " — ", button.text)

func _position_action_buttons() -> void:
  var buttons := action_buttons.get_children()
  var center := radial_container.size / 2.0
  var angle_step := TAU / buttons.size()

  for i in range(buttons.size()):
    var button := buttons[i] as Button # Just in case some children is not a Button
    var angle := -PI / 2.0 + angle_step * i
    var direction := Vector2(cos(angle), sin(angle))
    button.position = (center + direction * BUTTON_RADIUS - button.size / 2.0)

func _position_object_image() -> void:
  object_image.position = (radial_container.size / 2.0 - object_image.size / 2.0)

func _on_action_button_pressed(button: Button) -> void:
  var action_id: String = button.get_meta("action_id")
  print("Acción seleccionada: ", action_id)
  action_selected.emit(action_id)
