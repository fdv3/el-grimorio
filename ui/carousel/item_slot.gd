class_name ItemSlot
extends Button

var item: Item = null

func set_item(new_item: Item) -> void:
  item = new_item
  icon = item.icon if item != null else null
  tooltip_text = item.get_stats_text() if item != null else ""
