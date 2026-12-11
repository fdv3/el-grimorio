class_name Embers
extends InteractiveObject
## The embers in the cabin fireplace: they light the torch and can be put out with the bucket of water.

@export var unlit_torch: InventoryItem
@export var lit_torch: InventoryItem
@export var light_sound: AudioStream
@export var full_bucket: InventoryItem
@export var empty_bucket: InventoryItem
@export var extinguish_sound: AudioStream
@export var extinguished_embers: Node2D
@export var steam: AnimatedSprite2D
@export var trapped_scroll: InteractiveObject
@export var released_scroll: InteractiveObject
@export var extinguished_smoke: AnimatedSprite2D
## Seconds after the water hits before the smoke shows.
@export var smoke_delay: float = 0.5

func _ready() -> void:
  super()
  steam.animation_finished.connect(steam.hide)

func get_item_rejection(item: Item) -> String:
  if item == unlit_torch or item == full_bucket:
    return ""
  return super(item)

func receive_item(item: Item) -> String:
  if item == full_bucket:
    _extinguish()
    return tr("You throw the water over the embers. They go out with a violent hiss.")
  play_sound(light_sound)
  return tr("You manage to light the torch with the embers.")

func get_replacement_after_use(item: Item) -> InventoryItem:
  if item == unlit_torch:
    return lit_torch
  if item == full_bucket:
    return empty_bucket
  return null

func _extinguish() -> void:
  is_active = false
  hide()
  extinguished_embers.show()
  play_sound(extinguish_sound)
  steam.show()
  steam.play()
  trapped_scroll.is_active = false
  trapped_scroll.hide()
  released_scroll.is_active = true
  released_scroll.show()
  await get_tree().create_timer(smoke_delay, false).timeout
  extinguished_smoke.show()
