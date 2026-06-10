extends Resource

@export var objective_id: String = ""
@export var display_name: String = ""
@export var required_count: int = 1


func build_state() -> Dictionary:
	return {
		"current": 0,
		"required": maxi(1, required_count),
		"display_name": display_name,
	}

