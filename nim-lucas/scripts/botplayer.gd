extends Node
class_name botPlayer

static  func choose_move(piles: Array[int]) -> Dictionary:
	var move := NimSolver.best_move(piles)
	if not move.is_empty():
		return move
	
	for i in range(piles.size()):
		if piles[i] > 0:
			return {
				"pile_index": i,
				"amount_to_remove": 1,
				"resulting_count": piles[i] - 1
			}
	
	return {}

static func play_turn(state: GameState) -> void:
	var move := choose_move(state.get_piles())
	if move.is_empty():
		return
	state.play_move(move["pile_index"], move["amount_to_remove"])
