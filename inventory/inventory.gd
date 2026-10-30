class_name Inventory
extends RefCounted

signal inventory_changed

var _items: Array[InventoryItem] = []
var money: int = 0

func add_money(amount: int) -> void:
  if amount <= 0:
    return
  money += amount
  inventory_changed.emit()

func spend_money(amount: int) -> bool:
  if amount <= 0 or amount > money:
    return false
  money -= amount
  inventory_changed.emit()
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

func get_items() -> Array[InventoryItem]:
  return _items.duplicate() # Return a copy of the array to prevent from being modified in the destination.

func get_item_count() -> int:
  return _items.size()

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
