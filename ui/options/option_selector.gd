class_name OptionSelector
extends HBoxContainer
## Shows one option at a time between two arrows. The arrows step through the options and wrap around.

signal option_changed(index: int)

## Translation keys of the options, in order.
@export var options: PackedStringArray

var _index: int = 0

@onready var previous_button: Button = $PreviousButton
@onready var next_button: Button = $NextButton
@onready var value_label: Label = $Value

func _ready() -> void:
  previous_button.pressed.connect(_on_previous_button_pressed)
  next_button.pressed.connect(_on_next_button_pressed)
  _refresh()

## Shows an option without emitting option_changed, e.g. the saved one when the menu opens.
func select(index: int) -> void:
  _index = index
  _refresh()

func _on_previous_button_pressed() -> void:
  _step(-1)

func _on_next_button_pressed() -> void:
  _step(1)

func _step(direction: int) -> void:
  _index = wrapi(_index + direction, 0, options.size())
  _refresh()
  option_changed.emit(_index)

func _refresh() -> void:
  value_label.text = options[_index]
