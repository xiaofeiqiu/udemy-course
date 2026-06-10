extends Resource

@export var effect_id: StringName = &"effect"


func apply(context: RefCounted) -> Dictionary:
	return {
		"effect_id": effect_id,
		"applied": false,
	}

