extends Node

signal quest_accepted(quest_id: String)
signal quest_progressed(quest_id: String, objective_id: String, current: int, required: int)
signal quest_completed(quest_id: String)
signal quest_reward_claimed(quest_id: String)

const SLIME_QUEST_ID := "slime_cleanup"
const DEFEAT_SLIME := "defeat_slime"
const COLLECT_HERB := "collect_herb"

var active_quests: Dictionary = {}
var completed_quests: Dictionary = {}
var claimed_rewards: Dictionary = {}
var restore_order: int = 40


func reset_quests() -> void:
	active_quests.clear()
	completed_quests.clear()
	claimed_rewards.clear()


func accept_quest(quest_id: String = SLIME_QUEST_ID) -> bool:
	if active_quests.has(quest_id) or completed_quests.has(quest_id):
		return false

	active_quests[quest_id] = {
		"objectives": {
			DEFEAT_SLIME: {"current": 0, "required": 2},
			COLLECT_HERB: {"current": 0, "required": 1},
		}
	}
	quest_accepted.emit(quest_id)
	return true


func progress_objective(objective_id: String, amount: int = 1, quest_id: String = SLIME_QUEST_ID) -> bool:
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


func can_complete(quest_id: String = SLIME_QUEST_ID) -> bool:
	if not active_quests.has(quest_id):
		return false

	var objectives: Dictionary = active_quests[quest_id].get("objectives", {})
	for objective_id in objectives.keys():
		var objective: Dictionary = objectives[objective_id]
		if int(objective.get("current", 0)) < int(objective.get("required", 1)):
			return false
	return true


func claim_reward(quest_id: String = SLIME_QUEST_ID) -> bool:
	if not can_complete(quest_id):
		return false

	active_quests.erase(quest_id)
	completed_quests[quest_id] = true
	claimed_rewards[quest_id] = true
	quest_reward_claimed.emit(quest_id)
	return true


func is_active(quest_id: String = SLIME_QUEST_ID) -> bool:
	return active_quests.has(quest_id)


func is_completed(quest_id: String = SLIME_QUEST_ID) -> bool:
	return completed_quests.has(quest_id)


func has_claimed_reward(quest_id: String = SLIME_QUEST_ID) -> bool:
	return claimed_rewards.has(quest_id)


func get_objective_current(objective_id: String, quest_id: String = SLIME_QUEST_ID) -> int:
	if not active_quests.has(quest_id):
		return 0
	var objectives: Dictionary = active_quests[quest_id].get("objectives", {})
	if not objectives.has(objective_id):
		return 0
	return int(objectives[objective_id].get("current", 0))


func get_status_text() -> String:
	if has_claimed_reward():
		return "Quest complete: village is safe"
	if not is_active():
		return "Quest available: talk to the elder"

	var kill_now := get_objective_current(DEFEAT_SLIME)
	var herb_now := get_objective_current(COLLECT_HERB)
	if can_complete():
		return "Quest ready: return to the elder"
	return "Quest: slimes %d/2, herbs %d/1" % [kill_now, herb_now]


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

