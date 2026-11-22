class_name View
extends Node2D
## One screen of a location. NavigationManager shows and hides it.

## Shown instead of going back, for views the player should not leave the way they came. Empty: Go back works normally.
@export var go_back_text_key: String = ""
## Text shown the first time the player enters this view. Empty: nothing.
@export var first_visit_text_key: String = ""
## Humanity changed the first time the player enters this view: positive recovers it, negative takes it.
@export var first_visit_humanity_change: int = 0
var is_visited: bool = false
