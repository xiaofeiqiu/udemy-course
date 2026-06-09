extends Node

signal save_completed(path: String)
signal load_completed(path: String)
signal save_failed(path: String, reason: String)
signal load_failed(path: String, reason: String)

@export var save_path: String = "user://rpg_kit_dry_run_save.json"
@export var schema_version: int = 1

var registered_saveables: Array[Node] = []


func register_saveable(saveable: Node) -> void:
	if saveable == null or registered_saveables.has(saveable):
		return
	registered_saveables.append(saveable)


func unregister_saveable(saveable: Node) -> void:
	registered_saveables.erase(saveable)


func save_game() -> bool:
	var payload := save_state()
	var file := FileAccess.open(save_path, FileAccess.WRITE)
	if file == null:
		var reason := "FileAccess error %d" % FileAccess.get_open_error()
		save_failed.emit(save_path, reason)
		return false

	file.store_string(JSON.stringify(payload, "\t"))
	save_completed.emit(save_path)
	return true


func load_game() -> Dictionary:
	if not FileAccess.file_exists(save_path):
		load_failed.emit(save_path, "save file does not exist")
		return {}

	var file := FileAccess.open(save_path, FileAccess.READ)
	if file == null:
		var reason := "FileAccess error %d" % FileAccess.get_open_error()
		load_failed.emit(save_path, reason)
		return {}

	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY:
		load_failed.emit(save_path, "save file is not a dictionary payload")
		return {}

	var payload: Dictionary = parsed
	load_state(payload)
	load_completed.emit(save_path)
	return payload


func save_state() -> Dictionary:
	var saveables := {}
	for saveable in get_ordered_saveables():
		if not is_instance_valid(saveable):
			continue
		if not saveable.has_method("get_save_id") or not saveable.has_method("save_state"):
			continue
		saveables[str(saveable.get_save_id())] = saveable.save_state()

	return {
		"schema_version": schema_version,
		"saveables": saveables,
	}


func load_state(payload: Dictionary) -> void:
	var saveables: Dictionary = payload.get("saveables", {})
	for saveable in get_ordered_saveables():
		if not is_instance_valid(saveable):
			continue
		if not saveable.has_method("get_save_id") or not saveable.has_method("load_state"):
			continue

		var save_id := str(saveable.get_save_id())
		if saveables.has(save_id):
			saveable.load_state(saveables[save_id], null)


func get_ordered_saveables() -> Array[Node]:
	var ordered := registered_saveables.filter(func(node: Node) -> bool: return is_instance_valid(node))
	ordered.sort_custom(func(left: Node, right: Node) -> bool:
		return _restore_order(left) < _restore_order(right)
	)
	return ordered


func _restore_order(node: Node) -> int:
	var value: Variant = node.get("restore_order")
	return 0 if value == null else int(value)
