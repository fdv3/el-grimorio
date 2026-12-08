class_name ShoreWaves
extends AnimatedSprite2D
## Waves washing up the shore, with their sound synchronized with the animation.

@export var sound: AudioStreamPlayer

func _ready() -> void:
  animation_looped.connect(_on_animation_looped)
  visibility_changed.connect(_on_visibility_changed)

func _on_animation_looped() -> void:
  sound.play()

func _on_visibility_changed() -> void:
  if is_visible_in_tree():
    play()
    sound.play()
  else:
    stop()
    sound.stop()
