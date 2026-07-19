extends Node
class_name  NimSolver

static func nim_sum(piles: Array[int]) -> int:
	var result := 0
	for p in piles:
		result ^= p
	return result

static func is_losing_position(piles: Array[int]) -> bool:
	return nim_sum(piles) == 0

static func best_move(piles: Array[int]) -> Dictionary:
	var sum := nim_sum(piles)
	if sum == 0:
		return {}
	
	for i in range(piles.size()):
		var target := piles[i] ^ sum
		if target < piles[i]:
			return {
				"pile_index": i,
				"amount_to_remove": piles[i] - target,
				"resulting_count": target
			}
	
	return {}
