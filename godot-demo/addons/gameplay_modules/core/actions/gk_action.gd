extends Resource

@export var action_id: StringName = &"action"
@export var effects: Array[Resource] = []


func can_start(context: RefCounted) -> bool:
	return context != null


func start(context: RefCounted) -> Dictionary:
	var applied_results: Array[Dictionary] = []
	for effect in effects:
		if effect != null and effect.has_method("apply"):
			applied_results.append(effect.apply(context))

	return {
		"action_id": action_id,
		"applied": applied_results,
	}

