extends CanvasLayer
## Mouse cursor drawn by the game instead of the operating system, so it scales with the pixel art.

@onready var cursor: AnimatedSprite2D = $Cursor

func _ready() -> void:
  # Keeps following the mouse even while the game is paused.
  process_mode = Node.PROCESS_MODE_ALWAYS
  # An invisible system cursor instead of MOUSE_MODE_HIDDEN, which on macOS sometimes fails
  # to restore the system cursor when the mouse leaves or re-enters the window.
  var blank: Image = Image.create_empty(1, 1, false, Image.FORMAT_RGBA8)
  Input.set_custom_mouse_cursor(ImageTexture.create_from_image(blank))
  get_window().mouse_exited.connect(cursor.hide)
  get_window().mouse_entered.connect(cursor.show)

func _process(_delta: float) -> void:
  cursor.position = get_viewport().get_mouse_position().floor()
