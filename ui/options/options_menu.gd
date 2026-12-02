class_name OptionsMenu
extends PanelContainer
## Game options. Every change is applied and saved at once by the Settings autoload.

## Order of the options of DisplaySelector in the scene.
enum DisplayOption {
  FULLSCREEN,
  WINDOW
}

@onready var display_selector: OptionSelector = %DisplaySelector

func _ready() -> void:
  display_selector.select(DisplayOption.FULLSCREEN if Settings.is_fullscreen() else DisplayOption.WINDOW)
  display_selector.option_changed.connect(_on_display_selector_option_changed)

func _on_display_selector_option_changed(index: int) -> void:
  Settings.set_fullscreen(index == DisplayOption.FULLSCREEN)
