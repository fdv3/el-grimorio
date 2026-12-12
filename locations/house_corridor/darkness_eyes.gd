class_name DarknessEyes
extends Node2D
## Eyes that open at random in the darkness, stare for a while and close again.

## One animation per kind of eye: frame 0 closed, last frame open. Played backwards to close.
@export var eye_frames: SpriteFrames
## Where eyes can appear, in this node's coordinates.
@export var area: Rect2 = Rect2(10, 10, 620, 250)
@export var max_eyes: int = 15
## Seconds between one eye opening and the next (min, max).
@export var wait_range: Vector2 = Vector2(0.5, 2.0)
## Seconds an eye stays open (min, max).
@export var stay_range: Vector2 = Vector2(2.0, 5.0)
## max_eyes and wait_range when humanity is gone (corruption level 10). In between, they are interpolated.
@export var max_eyes_corrupted: int = 30
@export var wait_range_corrupted: Vector2 = Vector2(0.1, 0.4)

## 0 at full humanity, 10 when it is gone. Set by Main for every node in GameConstants.GROUP_CORRUPTION.
var corruption_level: int = 0
var _taken: Array[Rect2] = []

@onready var timer: Timer = $Timer

func _ready() -> void:
  add_to_group(GameConstants.GROUP_CORRUPTION)
  timer.timeout.connect(_on_timer_timeout)
  _wait()

func _wait() -> void:
  var wait: Vector2 = wait_range.lerp(wait_range_corrupted, corruption_level / 10.0)
  timer.start(randf_range(wait.x, wait.y))

func _on_timer_timeout() -> void:
  if is_visible_in_tree() and _taken.size() < roundi(lerpf(max_eyes, max_eyes_corrupted, corruption_level / 10.0)):
    _open_eye()
  _wait()

func _open_eye() -> void:
  var kinds: PackedStringArray = eye_frames.get_animation_names()
  var kind: String = kinds[randi() % kinds.size()]
  var rect: Rect2 = _free_rect(eye_frames.get_frame_texture(kind, 0).get_size())
  if not rect.has_area():
    return
  var eye := AnimatedSprite2D.new()
  eye.sprite_frames = eye_frames
  eye.centered = false
  eye.position = rect.position
  add_child(eye)
  _taken.append(rect)
  eye.play(kind)
  await eye.animation_finished
  await get_tree().create_timer(randf_range(stay_range.x, stay_range.y), false).timeout
  if not is_instance_valid(eye):
    return
  eye.play_backwards(kind)
  await eye.animation_finished
  _taken.erase(rect)
  eye.queue_free()

## A random place for an eye of [param size] that does not touch the others. Empty if none was found.
func _free_rect(size: Vector2) -> Rect2:
  for attempt in 10:
    var corner := Vector2(randf_range(area.position.x, area.end.x - size.x), randf_range(area.position.y, area.end.y - size.y)).floor()
    var rect := Rect2(corner, size)
    if not _taken.any(func(other: Rect2) -> bool: return other.grow(6).intersects(rect)):
      return rect
  return Rect2()
