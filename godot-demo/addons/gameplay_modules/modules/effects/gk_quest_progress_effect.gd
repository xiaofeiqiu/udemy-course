extends "res://addons/gameplay_modules/core/effects/gk_effect.gd"

@export var quest_id: String = ""
@export var objective_id: String = ""
@export var amount: int = 1


func _init() -> void:
	effect_id = &"quest_progress"


func apply(context: RefCounted) -> Dictionary:
	if context == null:
		return {"effect_id": effect_id, "applied": false, "reason": "missing context"}

	var resolved_objective_id: String = objective_id
	if resolved_objective_id.is_empty():
		resolved_objective_id = str(context.payload.get("objective_id", ""))
	var resolved_quest_id: String = quest_id
	if resolved_quest_id.is_empty():
		resolved_quest_id = str(context.payload.get("quest_id", ""))
	var resolved_amount: int = amount
	if context.payload.has("quest_amount"):
		resolved_amount = int(context.payload["quest_amount"])

	var applied: bool = false
	for target_actor in context.get_targets():
		if target_actor == null or not target_actor.has_method("progress_quest"):
			continue
		applied = target_actor.progress_quest(resolved_objective_id, resolved_amount, resolved_quest_id) or applied

	context.emit_event(&"quest_progressed", {
		"quest_id": resolved_quest_id,
		"objective_id": resolved_objective_id,
		"amount": resolved_amount,
		"applied": applied,
	})
	return {
		"effect_id": effect_id,
		"applied": applied,
		"quest_id": resolved_quest_id,
		"objective_id": resolved_objective_id,
	}

