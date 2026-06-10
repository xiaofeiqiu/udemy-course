extends Node

signal quest_accepted(quest_id: String)
signal quest_progressed(quest_id: String, objective_id: String, current: int, required: int)
signal quest_completed(quest_id: String)
signal quest_reward_claimed(quest_id: String)

var quest_definitions: Dictionary = {}
var active_quests: Dictionary = {}
var completed_quests: Dictionary = {}
var claimed_rewards: Dictionary = {}
var restore_order: int = 40


func reset_quests() -> void:
	active_quests.clear()
	completed_quests.clear()
	claimed_rewards.clear()


func register_quest(definition: Resource) -> void:
	if definition == null:
		return
	var quest_id: String = str(definition.get("quest_id"))
	if quest_id.is_empty():
		return
	quest_definitions[quest_id] = definition


func accept_quest(quest_id: String = "") -> bool:
	quest_id = _resolve_quest_id(quest_id)
	if quest_id.is_empty():
		return false
	if active_quests.has(quest_id) or completed_quests.has(quest_id):
		return false

	var definition: Resource = quest_definitions.get(quest_id, null)
	if definition == null:
		return false

	active_quests[quest_id] = {
		"display_name": str(definition.get("display_name")),
		"objectives": definition.build_objective_state(),
	}
	quest_accepted.emit(quest_id)
	return true


func progress_objective(objective_id: String, amount: int = 1, quest_id: String = "") -> bool:
	quest_id = _resolve_quest_id(quest_id)
	if amount <= 0 or not active_quests.has(quest_id):
		return false

	var quest: Dictionary = active_quests[quest_id]
	var objectives: Dictionary = quest.get("objectives", {})
	if not objectives.has(objective_id):
		return false

	var objective: Dictionary = objectives[objective_id]
	var old_value := int(objective.get("current", 0))
	var required := int(objective.get("required", 1))
	var next_value := mini(required, old_value + amount)
	objective["current"] = next_value
	objectives[objective_id] = objective
	quest["objectives"] = objectives
	active_quests[quest_id] = quest

	if next_value != old_value:
		quest_progressed.emit(quest_id, objective_id, next_value, required)
		if can_complete(quest_id):
			quest_completed.emit(quest_id)
		return true

	return false


func can_complete(quest_id: String = "") -> bool:
	quest_id = _resolve_quest_id(quest_id)
	if not active_quests.has(quest_id):
		return false

	var objectives: Dictionary = active_quests[quest_id].get("objectives", {})
	for objective_id in objectives.keys():
		var objective: Dictionary = objectives[objective_id]
		if int(objective.get("current", 0)) < int(objective.get("required", 1)):
			return false
	return true


func claim_reward(quest_id: String = "") -> bool:
	quest_id = _resolve_quest_id(quest_id)
	if not can_complete(quest_id):
		return false

	active_quests.erase(quest_id)
	completed_quests[quest_id] = true
	claimed_rewards[quest_id] = true
	quest_reward_claimed.emit(quest_id)
	return true


func is_active(quest_id: String = "") -> bool:
	quest_id = _resolve_quest_id(quest_id)
	return active_quests.has(quest_id)


func is_completed(quest_id: String = "") -> bool:
	quest_id = _resolve_quest_id(quest_id)
	return completed_quests.has(quest_id)


func has_claimed_reward(quest_id: String = "") -> bool:
	quest_id = _resolve_quest_id(quest_id)
	return claimed_rewards.has(quest_id)


func get_objective_current(objective_id: String, quest_id: String = "") -> int:
	quest_id = _resolve_quest_id(quest_id)
	if not active_quests.has(quest_id):
		return 0
	var objectives: Dictionary = active_quests[quest_id].get("objectives", {})
	if not objectives.has(objective_id):
		return 0
	return int(objectives[objective_id].get("current", 0))


func get_status_text() -> String:
	if active_quests.is_empty():
		if not claimed_rewards.is_empty():
			return "Quest complete"
		return "No active quest"

	var quest_id: String = _resolve_quest_id("")
	var quest: Dictionary = active_quests.get(quest_id, {})
	var display_name: String = str(quest.get("display_name", quest_id))
	if can_complete(quest_id):
		return "Quest ready: %s" % display_name

	var parts: Array[String] = []
	var objectives: Dictionary = quest.get("objectives", {})
	for objective_id in objectives.keys():
		var objective: Dictionary = objectives[objective_id]
		var label: String = str(objective.get("display_name", objective_id))
		parts.append("%s %d/%d" % [
			label,
			int(objective.get("current", 0)),
			int(objective.get("required", 1)),
		])
	return "%s: %s" % [display_name, ", ".join(parts)]


func get_save_id() -> String:
	return "player.quest"


func save_state() -> Dictionary:
	return {
		"active_quests": active_quests.duplicate(true),
		"completed_quests": completed_quests.duplicate(true),
		"claimed_rewards": claimed_rewards.duplicate(true),
	}


func load_state(data: Dictionary, resolver: Variant = null) -> void:
	active_quests = data.get("active_quests", {}).duplicate(true)
	completed_quests = data.get("completed_quests", {}).duplicate(true)
	claimed_rewards = data.get("claimed_rewards", {}).duplicate(true)


func _resolve_quest_id(quest_id: String) -> String:
	if not quest_id.is_empty():
		return quest_id
	if not active_quests.is_empty():
		return str(active_quests.keys()[0])
	if not quest_definitions.is_empty():
		return str(quest_definitions.keys()[0])
	return ""
