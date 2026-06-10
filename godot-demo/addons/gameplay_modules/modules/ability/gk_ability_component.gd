extends Node

signal ability_used(ability_id: StringName, result: Dictionary)
signal ability_blocked(ability_id: StringName, reason: String)

var actor: Node
var action_runner: Node
var abilities: Dictionary = {}


func setup(new_actor: Node, new_action_runner: Node) -> void:
	actor = new_actor
	action_runner = new_action_runner


func register_ability(definition: Resource) -> void:
	if definition == null:
		return
	abilities[definition.get("ability_id")] = definition


func has_ability(ability_id: StringName) -> bool:
	return abilities.has(ability_id)


func can_use(ability_id: StringName) -> bool:
	if not abilities.has(ability_id) or action_runner == null:
		return false
	var definition: Resource = abilities[ability_id]
	var action: Resource = definition.get("action")
	if action == null:
		return false
	return action_runner.get_cooldown_remaining(action.get("action_id")) <= 0.0


func try_use(ability_id: StringName, targets: Array, payload: Dictionary = {}, event_bus: Node = null) -> Dictionary:
	if not abilities.has(ability_id):
		ability_blocked.emit(ability_id, "missing ability")
		return {"started": false, "reason": "missing ability"}
	if action_runner == null:
		ability_blocked.emit(ability_id, "missing action runner")
		return {"started": false, "reason": "missing action runner"}

	var definition: Resource = abilities[ability_id]
	var action: Resource = definition.get("action")
	if action == null:
		ability_blocked.emit(ability_id, "missing action")
		return {"started": false, "reason": "missing action"}

	var context: RefCounted = definition.build_context(actor, targets, payload, event_bus)
	var result: Dictionary = action_runner.try_start(action, context, float(definition.get("cooldown")))
	if bool(result.get("started", false)):
		ability_used.emit(ability_id, result)
	else:
		ability_blocked.emit(ability_id, str(result.get("reason", "blocked")))
	return result


func begin_cooldown(ability_id: StringName) -> void:
	if not abilities.has(ability_id) or action_runner == null:
		return
	var definition: Resource = abilities[ability_id]
	var action: Resource = definition.get("action")
	if action != null:
		action_runner.begin_cooldown(action.get("action_id"), float(definition.get("cooldown")))


func apply_effects(ability_id: StringName, targets: Array, payload: Dictionary = {}, event_bus: Node = null) -> Dictionary:
	if not abilities.has(ability_id):
		return {"applied": false, "reason": "missing ability"}

	var definition: Resource = abilities[ability_id]
	var action: Resource = definition.get("action")
	if action == null:
		return {"applied": false, "reason": "missing action"}

	var context: RefCounted = definition.build_context(actor, targets, payload, event_bus)
	var result: Dictionary = action.start(context)
	return {"applied": true, "result": result}


func get_cooldown_remaining(ability_id: StringName) -> float:
	if not abilities.has(ability_id) or action_runner == null:
		return 0.0
	var definition: Resource = abilities[ability_id]
	var action: Resource = definition.get("action")
	if action == null:
		return 0.0
	return action_runner.get_cooldown_remaining(action.get("action_id"))
