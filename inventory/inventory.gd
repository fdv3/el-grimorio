class_name Inventory
extends RefCounted

signal inventory_changed

var _items: Array[InventoryItem] = []
var _money: int = 0
## Setting it limits the value to zero or more and emits inventory_changed.
var money: int:
  get:
    return _money
  set(value):
    var new_money: int = maxi(value, 0)
    if new_money == _money:
      return
    _money = new_money
    inventory_changed.emit()

func add_money(amount: int) -> void:
  if amount <= 0:
    return
  money += amount

func spend_money(amount: int) -> bool:
  if amount <= 0 or amount > money:
    return false
  money -= amount
  return true

func add_item(item: InventoryItem) -> void:
  if item == null:
    return
  _items.append(item)
  inventory_changed.emit()

func remove_item(item_id: String) -> bool:
  for i in range(_items.size()):
    if _items[i].id == item_id:
      _items.remove_at(i)
      inventory_changed.emit()
      return true
  return false

## Puts [param new_item] in the slot of the item with [param item_id], so it keeps its place in the carousel.
func replace_item(item_id: String, new_item: InventoryItem) -> bool:
  for i in range(_items.size()):
    if _items[i].id == item_id:
      _items[i] = new_item
      inventory_changed.emit()
      return true
  return false

func get_items() -> Array[InventoryItem]:
  return _items.duplicate() # Returns a copy so callers cannot modify the internal list.

func has_item(item_id: String) -> bool:
  for item in _items:
    if item.id == item_id:
      return true
  return false

func clear() -> void:
  if _items.is_empty():
    return
  _items.clear()
  inventory_changed.emit()
