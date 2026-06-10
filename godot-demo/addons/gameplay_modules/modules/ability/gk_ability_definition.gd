extends Resource

@export var ability_id: StringName = &"ability"
@export var display_name: String = ""
@export var cooldown: float = 0.0
@export var action: Resource


func build_context(source_actor: Node, targets: Array, payload: Dictionary, event_bus: Node = null) -> RefCounted:
	var context_script: Script = preload("res://addons/gameplay_modules/core/effects/gk_effect_context.gd")
	var context: RefCounted = context_script.new().setup(source_actor, null, payload, event_bus)
	context.set_targets(targets)
	context.with_payload_value("ability_id", String(ability_id))
	return context
