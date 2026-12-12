class_name PortraitFace
extends Node2D
## The face of the creepy portrait. Now and then its eyes glow red and, at the brightest moment, the face
## changes to another expression (frame 0 of Face is the original one), which it keeps until the next glow.

## Seconds between glows: minimum (x) and maximum (y).
@export var wait_range: Vector2 = Vector2(5.0, 15.0)
## Frame of the eye glow at which the face changes: the brightest.
@export var change_frame: int = 3

@onready var _face: Sprite2D = $Face
@onready var _eyes: AnimatedSprite2D = $Eyes
@onready var _timer: Timer = $Timer

func _ready() -> void:
  _timer.timeout.connect(_eyes.play)
  _eyes.frame_changed.connect(_on_eyes_frame_changed)
  _eyes.animation_finished.connect(_wait)
  _wait()

func _on_eyes_frame_changed() -> void:
  if _eyes.is_playing() and _eyes.frame == change_frame:
    var other_faces := range(_face.hframes)
    other_faces.erase(_face.frame)
    _face.frame = other_faces.pick_random()

func _wait() -> void:
  _timer.start(randf_range(wait_range.x, wait_range.y))
