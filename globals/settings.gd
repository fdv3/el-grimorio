extends Node
## Player settings. They are applied at start and saved to user://settings.cfg on every change.

const _PATH := "user://settings.cfg"

var _config := ConfigFile.new()

func _ready() -> void:
  # On the first run there is no file and the defaults are used.
  _config.load(_PATH)
  if is_fullscreen():
    _apply_fullscreen(true)
  # Without a saved language, Godot uses the system's one, falling back to English.
  var locale: String = _config.get_value("general", "locale", "")
  if locale != "":
    TranslationServer.set_locale(locale)

func is_fullscreen() -> bool:
  return _config.get_value("display", "fullscreen", true)

func set_fullscreen(value: bool) -> void:
  _config.set_value("display", "fullscreen", value)
  _config.save(_PATH)
  _apply_fullscreen(value)

func _apply_fullscreen(value: bool) -> void:
  DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN if value else DisplayServer.WINDOW_MODE_MAXIMIZED)

func get_locale() -> String:
  return TranslationServer.get_locale()

func set_locale(locale: String) -> void:
  _config.set_value("general", "locale", locale)
  _config.save(_PATH)
  TranslationServer.set_locale(locale)
