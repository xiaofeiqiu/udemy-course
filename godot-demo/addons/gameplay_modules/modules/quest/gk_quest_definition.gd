extends Resource

@export var quest_id: String = ""
@export var display_name: String = ""
@export var objectives: Array = []


func build_objective_state() -> Dictionary:
	var state: Dictionary = {}
	for objective in objectives:
		if objective == null:
			continue
		var objective_id: String = str(objective.get("objective_id"))
		if objective_id.is_empty():
			continue
		state[objective_id] = objective.build_state()
	return state

