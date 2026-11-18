class_name InventoryPanel
extends PanelContainer

signal item_selected(item: InventoryItem)
signal item_hovered(item: InventoryItem)

@onready var money_amount: Label = %InventoryContent/MoneySlot/Amount
@onready var item_carousel: Carousel = %InventoryContent/ItemCarousel

var _player_character: PlayerCharacter

func _ready() -> void:
  item_carousel.item_selected.connect(_on_item_selected)
  item_carousel.item_hovered.connect(_on_item_hovered)

func _refresh_inventory_view() -> void:
  money_amount.text = str(_player_character.inventory.money)
  item_carousel.set_items(_player_character.inventory.get_items())

func _on_item_selected(item: Item) -> void:
  item_selected.emit(item as InventoryItem)

func _on_item_hovered(item: Item) -> void:
  item_hovered.emit(item as InventoryItem)

func set_player_character(new_player: PlayerCharacter) -> void:
  _player_character = new_player
  _player_character.inventory.inventory_changed.connect(_refresh_inventory_view)
  _refresh_inventory_view()
