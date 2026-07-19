extends Node
class_name  GameState

signal pile_changed(pile_index: int, new_count: int)
signal turn_changed(player_index: int)
signal game_over(winner_index: int)

var piles: Array[int] = []
var current_player: int = 0
var num_players: int = 2

func setup(initial_piles: Array[int]) -> void:
	piles = initial_piles.duplicate()
	current_player = 0

func play_move(pile_index: int, amount: int) -> bool:
	if not is_valid_move(pile_index, amount):
		return false
	
	piles[pile_index] -= amount
	pile_changed.emit(pile_index, piles[pile_index])
	
	if is_game_over():
		game_over.emit(current_player)
		return true
	
	current_player = (current_player + 1) % num_players
	turn_changed.emit(current_player)
	return true

func is_valid_move(pile_index: int, amount: int) -> bool:
	if pile_index < 0 or pile_index >= piles.size():
		return false
	if amount <= 0:
		return false
	if amount > piles[pile_index]:
		return false
	return true

func is_game_over() -> bool:
	for count in piles:
		if count > 0:
			return false
	return true

func get_piles() -> Array[int]:
	return piles.duplicate()
