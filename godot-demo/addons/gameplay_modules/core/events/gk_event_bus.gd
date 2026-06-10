extends Node

signal gameplay_event(event_name: StringName, payload: Dictionary)

var emitted_counts: Dictionary = {}


func emit_gameplay_event(event_name: StringName, payload: Dictionary = {}) -> void:
	emitted_counts[event_name] = int(emitted_counts.get(event_name, 0)) + 1
	gameplay_event.emit(event_name, payload)


func get_count(event_name: StringName) -> int:
	return int(emitted_counts.get(event_name, 0))

