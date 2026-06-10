extends Resource

var rewards: Array = []

var _next_index: int = 0


func roll() -> Resource:
	if rewards.is_empty():
		return null
	var reward: Resource = rewards[_next_index % rewards.size()]
	_next_index += 1
	return reward
