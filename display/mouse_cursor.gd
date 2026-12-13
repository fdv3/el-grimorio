extends CanvasLayer
## Mouse cursor drawn by the game instead of the operating system, so it scales with the pixel art.

@onready var cursor: AnimatedSprite2D = $Cursor

func _ready() -> void:
  # Keeps following the mouse even while the game is paused.
  process_mode = Node.PROCESS_MODE_ALWAYS
  # An invisible system cursor instead of MOUSE_MODE_HIDDEN, which on macOS sometimes fails
  # to restore the system cursor when the mouse leaves or re-enters the window.
  var blank: Image = Image.create_empty(1, 1, false, Image.FORMAT_RGBA8)
  var blank_texture: ImageTexture = ImageTexture.create_from_image(blank)
  for shape in range(Input.CURSOR_HELP + 1):
    Input.set_custom_mouse_cursor(blank_texture, shape)
  get_window().mouse_exited.connect(cursor.hide)
  get_window().mouse_entered.connect(cursor.show)
  get_window().focus_entered.connect(_on_window_focus_entered)

func _input(event: InputEvent) -> void:
  var motion: InputEventMouseMotion = event as InputEventMouseMotion
  if motion != null and get_viewport().get_visible_rect().has_point(motion.position):
    _refresh_system_cursor()

## On macOS a fast entry into the window can leave the system arrow on screen, even after the
## mouse_entered signal. The system only applies the cursor when its shape changes, so
## switching shape and back forces the blank one again. Only inside the window: macOS keeps
## sending motion events for a moment after the mouse leaves, and they would hide its cursor.
func _refresh_system_cursor() -> void:
  DisplayServer.cursor_set_shape(DisplayServer.CURSOR_CROSS)
  DisplayServer.cursor_set_shape(DisplayServer.CURSOR_ARROW)

func _process(_delta: float) -> void:
  var mouse_position: Vector2 = get_viewport().get_mouse_position().floor()
  # Setting the same position still counts as a change and would redraw the screen every frame.
  if cursor.position != mouse_position:
    cursor.position = mouse_position

## mouse_entered only arrives when the mouse moves, so returning to the game without moving it
## would leave the cursor hidden.
func _on_window_focus_entered() -> void:
  if get_viewport().get_visible_rect().has_point(get_viewport().get_mouse_position()):
    cursor.show()
