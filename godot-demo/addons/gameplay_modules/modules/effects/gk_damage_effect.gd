extends "res://addons/gameplay_modules/core/effects/gk_effect.gd"

@export var amount: int = 0
@export var payload_amount_key: String = "damage"


func _init() -> void:
	effect_id = &"damage"


func apply(context: RefCounted) -> Dictionary:
	if context == null:
		return {"effect_id": effect_id, "applied": false, "reason": "missing context"}

	var damage_amount: int = amount
	if damage_amount <= 0:
		damage_amount = int(context.payload.get(payload_amount_key, 0))

	var total_applied: int = 0
	var target_count: int = 0
	for target_actor in context.get_targets():
		if target_actor == null or not target_actor.has_method("apply_damage"):
			continue
		var applied: int = target_actor.apply_damage(damage_amount, context.source_actor, context.payload)
		if applied > 0:
			total_applied += applied
			target_count += 1

	context.emit_event(&"damage_applied", {
		"amount": total_applied,
		"target_count": target_count,
		"source": context.source_actor,
	})
	return {
		"effect_id": effect_id,
		"applied": total_applied > 0,
		"amount": total_applied,
		"target_count": target_count,
	}

