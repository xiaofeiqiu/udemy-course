extends Node

signal component_registered(key: StringName, component: Node)

@export var actor_id: StringName = &"actor"

var owner_node: Node
var components: Dictionary = {}


func setup(new_actor_id: StringName, new_owner_node: Node) -> void:
	actor_id = new_actor_id
	owner_node = new_owner_node


func register_component(key: StringName, component: Node) -> void:
	if component == null:
		return
	components[key] = component
	component_registered.emit(key, component)


func get_component(key: StringName) -> Node:
	return components.get(key, null)


func has_component(key: StringName) -> bool:
	return components.has(key) and is_instance_valid(components[key])


func get_world_node() -> Node:
	if owner_node != null:
		return owner_node
	return get_parent()


func is_alive() -> bool:
	var health: Node = get_component(&"health")
	return health != null and health.has_method("is_alive") and health.is_alive()


func apply_damage(amount: int, source: Variant = null, meta: Dictionary = {}) -> int:
	var health: Node = get_component(&"health")
	if health == null or not health.has_method("apply_damage"):
		return 0
	return health.apply_damage(amount, _source_node(source), meta)


func heal(amount: int, source: Variant = null) -> int:
	var health: Node = get_component(&"health")
	if health == null or not health.has_method("heal"):
		return 0
	return health.heal(amount, _source_node(source))


func add_item(item_id: String, amount: int = 1) -> void:
	var inventory: Node = get_component(&"inventory")
	if inventory != null and inventory.has_method("add_item"):
		inventory.add_item(item_id, amount)


func add_gold(amount: int) -> void:
	var inventory: Node = get_component(&"inventory")
	if inventory != null and inventory.has_method("add_gold"):
		inventory.add_gold(amount)


func progress_quest(objective_id: String, amount: int = 1, quest_id: String = "") -> bool:
	var quest: Node = get_component(&"quest")
	if quest == null or not quest.has_method("progress_objective"):
		return false
	if quest_id.is_empty():
		return quest.progress_objective(objective_id, amount)
	return quest.progress_objective(objective_id, amount, quest_id)


func _source_node(source: Variant) -> Node:
	if source is Node:
		if source.has_method("get_world_node"):
			return source.get_world_node()
		return source
	return null

