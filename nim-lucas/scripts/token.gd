extends Area2D
class_name Token

signal token_clicked(token: Token)

const RADIUS: float = 18.0

var index_in_pile: int = -1
var _color: Color = Color(0.3, 0.6, 0.9)

func _ready() -> void:
	input_event.connect(_on_input_event)

func _draw() -> void:
	draw_circle(Vector2.ZERO, RADIUS, _color)

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		token_clicked.emit(self)

func set_highlighted(is_highlighted: bool) -> void:
	modulate = Color(1.3, 1.3, 0.6) if is_highlighted else Color(1, 1, 1)
	queue_redraw()
