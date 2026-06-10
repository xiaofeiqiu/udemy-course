extends Resource

@export var reward_id: StringName = &"reward"
@export var item_id: String = ""
@export var amount: int = 1
@export var gold: int = 0
var effects: Array = []


func build_payload() -> Dictionary:
	return {
		"reward_id": String(reward_id),
		"item_id": item_id,
		"item_amount": amount,
		"gold": gold,
	}


func apply(context: RefCounted) -> Array[Dictionary]:
	var results: Array[Dictionary] = []
	if context != null:
		for key in build_payload().keys():
			context.payload[key] = build_payload()[key]
	for effect in effects:
		if effect != null and effect.has_method("apply"):
			results.append(effect.apply(context))
	return results
