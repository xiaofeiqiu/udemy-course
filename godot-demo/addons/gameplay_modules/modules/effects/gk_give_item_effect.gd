extends "res://addons/gameplay_modules/core/effects/gk_effect.gd"

@export var item_id: String = ""
@export var amount: int = 1
@export var gold: int = 0


func _init() -> void:
	effect_id = &"give_item"


func apply(context: RefCounted) -> Dictionary:
	if context == null:
		return {"effect_id": effect_id, "applied": false, "reason": "missing context"}

	var resolved_item_id: String = item_id
	if resolved_item_id.is_empty():
		resolved_item_id = str(context.payload.get("item_id", ""))
	var resolved_amount: int = amount
	if context.payload.has("item_amount"):
		resolved_amount = int(context.payload["item_amount"])
	var resolved_gold: int = gold
	if context.payload.has("gold"):
		resolved_gold = int(context.payload["gold"])

	var applied: bool = false
	for target_actor in context.get_targets():
		if target_actor == null:
			continue
		if resolved_gold > 0 and target_actor.has_method("add_gold"):
			target_actor.add_gold(resolved_gold)
			applied = true
		if not resolved_item_id.is_empty() and resolved_amount > 0 and target_actor.has_method("add_item"):
			target_actor.add_item(resolved_item_id, resolved_amount)
			applied = true

	context.emit_event(&"item_given", {
		"item_id": resolved_item_id,
		"amount": resolved_amount,
		"gold": resolved_gold,
	})
	return {
		"effect_id": effect_id,
		"applied": applied,
		"item_id": resolved_item_id,
		"amount": resolved_amount,
		"gold": resolved_gold,
	}

