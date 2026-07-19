extends Node2D
class_name Pile

signal move_requested(amount: int)

@export var token_scene: PackedScene
@export var token_spacing: float = 48.0

var tokens: Array[Token] = []
var hovered_index: int = -1

func render(count: int) -> void:
	_cleaar_tokens()
	for i in range(count):
		var token: Token = token_scene.instantiate()
		token.index_in_pile = i
		token.position = Vector2(i * token_spacing, 0)
		token.token_clicked.connect(_on_token_clicked)
		token.token_clicked.connect(_on_token_hovered.bind(i))
		add_child(token)
		tokens.append(token)

func _cleaar_tokens() -> void:
	for t in tokens:
		t.queue_free()
	tokens.clear()

func _on_token_hovered(index: int) -> void:
	hovered_index = index
	for i in range(tokens.size()):
		tokens[i].set_highlighted(i >= index)

func _on_token_clicked(token: Token) -> void:
	var amount := tokens.size() - token.index_in_pile
	move_requested.emit(amount)
