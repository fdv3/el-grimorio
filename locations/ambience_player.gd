class_name AmbiencePlayer
extends AudioStreamPlayer
## Loops the ambience of the location the player is in.

func play_location_ambience(location: Location) -> void:
  if stream == location.ambience:
    return
  stream = location.ambience
  if stream != null:
    # Starts at a random point, so coming back does not repeat the beginning of the loop.
    play(randf() * stream.get_length())
