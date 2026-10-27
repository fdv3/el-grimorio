class_name Character
extends Node2D

@export var character_name: String = ""
@export var is_active: bool = true
var _humanity: int = 100
@export var humanity: int:
  get:
    return _humanity
  set(value):
    _humanity = clampi(value, 0, 100)
var _essence: int = 0
@export var essence: int:
  get:
    return _essence
  set(value):
    _essence = maxi(value, 0)
var inventory: Inventory = Inventory.new()
