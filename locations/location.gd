class_name Location
extends Node2D
## Base class for game locations. Each location configures its own views and objects, so whoever loads it does not need to know its internal nodes.

## View shown when entering this location if no other view is requested.
@export var default_view: Node2D
