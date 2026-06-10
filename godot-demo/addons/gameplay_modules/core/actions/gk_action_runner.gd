extends Node

signal action_started(action_id: StringName)
signal action_finished(action_id: StringName, result: Dictionary)
signal action_blocked(action_id: StringName, reason: String)

var cooldowns: Dictionary = {}
var last_action_id: StringName = &""
var started_count: int = 0


func tick(delta: float) -> void:
	for action_id in cooldowns.keys():
		cooldowns[action_id] = maxf(0.0, float(cooldowns[action_id]) - delta)


func try_start(action: Resource, context: RefCounted, cooldown: float = 0.0) -> Dictionary:
	if action == null:
		action_blocked.emit(&"", "missing action")
		return {"started": false, "reason": "missing action"}

	var action_id: StringName = action.get("action_id")
	if get_cooldown_remaining(action_id) > 0.0:
		action_blocked.emit(action_id, "cooldown")
		return {"started": false, "reason": "cooldown"}

	if action.has_method("can_start") and not action.can_start(context):
		action_blocked.emit(action_id, "action rejected context")
		return {"started": false, "reason": "action rejected context"}

	last_action_id = action_id
	started_count += 1
	action_started.emit(action_id)
	var result: Dictionary = action.start(context)
	if cooldown > 0.0:
		cooldowns[action_id] = cooldown
	action_finished.emit(action_id, result)
	return {"started": true, "result": result}


func begin_cooldown(action_id: StringName, cooldown: float) -> void:
	if cooldown > 0.0:
		cooldowns[action_id] = cooldown


func get_cooldown_remaining(action_id: StringName) -> float:
	return float(cooldowns.get(action_id, 0.0))

