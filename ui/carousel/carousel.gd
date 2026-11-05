class_name Carousel
extends HBoxContainer
## Row of item slots that scrolls one slot at a time.

signal item_selected(item: Item)
## Emitted with null when the mouse leaves a slot or the slot is empty.
signal item_hovered(item: Item)

## Assigned in the Inspector instead of preload() so the reference survives when moving files.
@export var slot_scene: PackedScene
@export var visible_slot_count: int = 5
@export var slot_minimum_size: Vector2 = Vector2.ZERO
## Theme type variation applied to the slots, so each carousel can frame them differently.
@export var slot_theme_type_variation: StringName = &"ItemSlot"
## Arrow icons, so each carousel can match the size of its slot frame.
@export var previous_icon: Texture2D
@export var next_icon: Texture2D

@onready var previous_button: Button = $PreviousButton
@onready var next_button: Button = $NextButton
@onready var slot_container: HBoxContainer = $Slots

var _items: Array[Item] = []
var _slots: Array[ItemSlot] = []
var _scroll_index: int = 0

func _ready() -> void:
  previous_button.icon = previous_icon
  next_button.icon = next_icon
  previous_button.pressed.connect(_on_previous_button_pressed)
  next_button.pressed.connect(_on_next_button_pressed)
  for i in range(visible_slot_count):
    var slot: ItemSlot = slot_scene.instantiate()
    slot.custom_minimum_size = slot_minimum_size
    slot.theme_type_variation = slot_theme_type_variation
    slot.slot_selected.connect(_on_slot_selected)
    slot.mouse_entered.connect(_on_slot_mouse_entered.bind(slot))
    slot.mouse_exited.connect(_on_slot_mouse_exited)
    slot_container.add_child(slot)
    _slots.append(slot)
  _refresh()

## Accepts arrays of any Item subclass. GDScript does not accept Array[Spell] where Array[Item] is expected even if Spell inherits from Item.
func set_items(items: Array) -> void:
  _items.assign(items)
  _refresh()

func _refresh() -> void:
  var max_index: int = maxi(0, _items.size() - _slots.size())
  _scroll_index = clampi(_scroll_index, 0, max_index)
  for i in range(_slots.size()):
    var item_index: int = _scroll_index + i
    _slots[i].set_item(_items[item_index] if item_index < _items.size() else null)
  previous_button.disabled = _scroll_index == 0
  next_button.disabled = _scroll_index >= max_index

func _on_previous_button_pressed() -> void:
  _scroll_index -= 1
  _refresh()

func _on_next_button_pressed() -> void:
  _scroll_index += 1
  _refresh()

func _on_slot_selected(slot: ItemSlot) -> void:
  if slot.item != null:
    item_selected.emit(slot.item)

func _on_slot_mouse_entered(slot: ItemSlot) -> void:
  item_hovered.emit(slot.item)

func _on_slot_mouse_exited() -> void:
  item_hovered.emit(null)
