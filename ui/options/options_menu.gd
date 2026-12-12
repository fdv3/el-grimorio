class_name OptionsMenu
extends PanelContainer
## Game options. Every change is applied and saved at once by the Settings autoload.

## Locale of each option of LanguageSelector, in the order of the scene.
const _LOCALES: PackedStringArray = ["en", "es"]

## Order of the options of DisplaySelector in the scene.
enum DisplayOption {
  FULLSCREEN,
  WINDOW
}

@onready var display_selector: OptionSelector = %DisplaySelector
@onready var language_selector: OptionSelector = %LanguageSelector
@onready var main_menu_button: Button = %MainMenuButton

func _ready() -> void:
  display_selector.select(DisplayOption.FULLSCREEN if Settings.is_fullscreen() else DisplayOption.WINDOW)
  display_selector.option_changed.connect(_on_display_selector_option_changed)
  # The locale may carry a region (es_ES).
  var language: int = _LOCALES.find(Settings.get_locale().get_slice("_", 0))
  # A language the game does not have shows as English, its fallback.
  language_selector.select(maxi(language, 0))
  language_selector.option_changed.connect(_on_language_selector_option_changed)

func _on_display_selector_option_changed(index: int) -> void:
  Settings.set_fullscreen(index == DisplayOption.FULLSCREEN)

func _on_language_selector_option_changed(index: int) -> void:
  Settings.set_locale(_LOCALES[index])

## Shows the button to go back to the main menu. Only the pause menu needs it.
func show_main_menu_button() -> void:
  main_menu_button.show()
