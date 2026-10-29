
class_name Inventory
extends RefCounted

signal inventory_changed

var items: Array[Dictionary] = []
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

func add_item(item_id: String, icon_texture: Texture2D) -> void:
  items.append({"id": item_id, "icon": icon_texture})
  inventory_changed.emit()

func remove_item(item_id: String) -> bool:
  for i in range(items.size()):
    if items[i]["id"] == item_id:
      items.remove_at(i)
      inventory_changed.emit()
      return true
  return false

func get_items() -> Array[Dictionary]:
  return items

func get_item_count() -> int:
  return items.size()

func has_item(item_id: String) -> bool:
  for item in items:
    if item["id"] == item_id:
      return true
  return false

func clear() -> void:
  if items.is_empty():
    return
  items.clear()
  inventory_changed.emit()
