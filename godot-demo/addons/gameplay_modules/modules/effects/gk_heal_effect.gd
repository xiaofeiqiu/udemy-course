extends "res://addons/gameplay_modules/core/effects/gk_effect.gd"

@export var amount: int = 0
@export var payload_amount_key: String = "heal"


func _init() -> void:
	effect_id = &"heal"


func apply(context: RefCounted) -> Dictionary:
	if context == null:
		return {"effect_id": effect_id, "applied": false, "reason": "missing context"}

	var heal_amount: int = amount
	if heal_amount <= 0:
		heal_amount = int(context.payload.get(payload_amount_key, 0))

	var total_applied: int = 0
	for target_actor in context.get_targets():
		if target_actor == null or not target_actor.has_method("heal"):
			continue
		total_applied += target_actor.heal(heal_amount, context.source_actor)

	context.emit_event(&"heal_applied", {"amount": total_applied, "source": context.source_actor})
	return {
		"effect_id": effect_id,
		"applied": total_applied > 0,
		"amount": total_applied,
	}

