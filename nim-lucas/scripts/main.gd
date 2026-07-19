extends Node2D
class_name Main

@onready var game_state: GameState = $GameState
@onready var piles_container: Node2D = $PilesContainer
@onready var turn_label: Label = $TurnLabel
@onready var bot_toggle_button: Button = $BotButton

var piles_nodes: Array[Pile] = []
var vs_bot: bool = false
var bot_player_index: int = 1

func _ready() -> void:
	piles_nodes.assign(piles_container.get_children())
	
	var initial_piles: Array[int] = [3, 5, 7]
	game_state.setup(initial_piles)
	
	for i in range(piles_nodes.size()):
		var pile := piles_nodes[i]
		pile.move_requested.connect(_on_pile_move_requested.bind(i))
		pile.render(initial_piles[i])
	
	game_state.pile_changed.connect(_on_pile_changed)
	game_state.pile_changed.connect(_on_turn_changed)
	game_state.game_over.connect(_on_game_over)
	
	bot_toggle_button.pressed.connect(_on_bot_toggle_pressed)
	
	_update_turn_label()

func _on_pile_move_requested(amount: int, pile_index: int) -> void:
	if vs_bot and game_state.current_player == bot_player_index:
		return
	game_state.play_move(pile_index, amount)

func _on_pile_changed(pile_index: int, new_count: int) -> void:
	piles_nodes[pile_index].render(new_count)

func _on_turn_changed(player_index: int) -> void:
	_update_turn_label()
	if vs_bot and player_index == bot_player_index:
		await  get_tree().create_timer(0.6).timeout
		botPlayer.play_turn(game_state)

func _on_game_over(winner_index: int) -> void:
	turn_label.text = "Player %d won!" % (winner_index + 1)

func _on_bot_toggle_pressed() -> void:
	vs_bot = not vs_bot
	bot_toggle_button.text = "Mode vs Bot" if vs_bot else "Mode: 2 players"

func _update_turn_label() -> void:
	turn_label.text = "Time for Player %d" % (game_state.current_player + 1)
