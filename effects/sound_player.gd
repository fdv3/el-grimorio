class_name SoundPlayer
extends AudioStreamPlayer
## Plays one-off sound effects that do not belong to any object in the scene.

func play_sound(sound: AudioStream) -> void:
  if sound == null:
    return
  stream = sound
  play()
