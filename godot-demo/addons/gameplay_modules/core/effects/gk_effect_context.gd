extends RefCounted

var source_actor: Node
var target_actor: Node
var targets: Array = []
var payload: Dictionary = {}
var event_bus: Node


func setup(new_source_actor: Node, new_target_actor: Node = null, new_payload: Dictionary = {}, new_event_bus: Node = null) -> RefCounted:
	source_actor = new_source_actor
	target_actor = new_target_actor
	targets.clear()
	if new_target_actor != null:
		targets.append(new_target_actor)
	payload = new_payload.duplicate(true)
	event_bus = new_event_bus
	return self


func set_targets(new_targets: Array) -> RefCounted:
	targets.clear()
	for target in new_targets:
		if target != null:
			targets.append(target)
	if targets.size() > 0:
		target_actor = targets[0]
	return self


func get_targets() -> Array:
	if targets.is_empty() and target_actor != null:
		return [target_actor]
	return targets


func with_payload_value(key: String, value: Variant) -> RefCounted:
	payload[key] = value
	return self


func emit_event(event_name: StringName, event_payload: Dictionary) -> void:
	if event_bus != null and event_bus.has_method("emit_gameplay_event"):
		event_bus.emit_gameplay_event(event_name, event_payload)
