class_name SpellEffect
extends Node2D
## Visual and sound effect of a spell on its target. Plays once when added to the tree, then frees itself.

signal finished

@onready var _animation: AnimatedSprite2D = $Animation
@onready var _sound: AudioStreamPlayer = $Sound

func _ready() -> void:
  _animation.play()
  _sound.play()
  await _animation.animation_finished
  if _sound.playing:
    await _sound.finished
  finished.emit()
  queue_free()
