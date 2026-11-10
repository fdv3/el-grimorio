class_name View
extends Node2D
## One screen of a location. NavigationManager shows and hides it.

## Shown instead of going back, for views the player should not leave the way they came. Empty: Go back works normally.
@export var go_back_text_key: String = ""
