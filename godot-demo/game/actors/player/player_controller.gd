extends CharacterBody2D

signal state_changed(old_state: StringName, new_state: StringName)

@export var move_speed: float = 220.0
@export var attack_damage: int = 18
@export var skill_damage: int = 32
@export var skill_cooldown: float = 1.4
@export var regen_per_second: float = 4.0
@export var radius: float = 18.0

var health: Node
var inventory: Node
var actor: Node
var ability_component: Node
var action_runner: Node
var last_move_direction: Vector2 = Vector2.RIGHT
var current_state: StringName = &"idle"
var skill_cooldown_remaining: float = 0.0
var level: int = 1
var xp: int = 0
var weapon_rank: int = 1
var can_control: bool = true
var play_bounds: Rect2 = Rect2(Vector2(32, 72), Vector2(896, 456))
var restore_order: int = 15

var _regen_buffer: float = 0.0


func setup(health_component: Node, inventory_component: Node, actor_node: Node = null, ability_component_node: Node = null, action_runner_node: Node = null) -> void:
	health = health_component
	inventory = inventory_component
	actor = actor_node
	ability_component = ability_component_node
	action_runner = action_runner_node
	if health != null and health.has_signal("died"):
		var callable := Callable(self, "_on_died")
		if not health.is_connected("died", callable):
			health.connect("died", callable)


func _physics_process(delta: float) -> void:
	if action_runner != null and action_runner.has_method("tick"):
		action_runner.tick(delta)
	if ability_component != null and ability_component.has_method("get_cooldown_remaining"):
		skill_cooldown_remaining = ability_component.get_cooldown_remaining(&"spark")
	else:
		skill_cooldown_remaining = maxf(0.0, skill_cooldown_remaining - delta)

	if _is_alive() and _can_regen():
		_regen_buffer += regen_per_second * delta
		var heal_amount: int = int(_regen_buffer)
		if heal_amount > 0:
			_regen_buffer -= heal_amount
			if actor != null and actor.has_method("heal"):
				actor.heal(heal_amount, actor)
			else:
				health.heal(heal_amount, self)

	if not can_control or not _is_alive():
		velocity = Vector2.ZERO
		queue_redraw()
		return

	var direction: Vector2 = read_move_input()
	if direction.length_squared() > 0.0:
		last_move_direction = direction

	velocity = direction * move_speed
	move_and_slide()
	position = position.clamp(play_bounds.position, play_bounds.position + play_bounds.size)
	set_state(&"move" if direction.length_squared() > 0.0 else &"idle")
	queue_redraw()


func read_move_input() -> Vector2:
	var direction: Vector2 = Vector2.ZERO
	if Input.is_action_pressed("move_left"):
		direction.x -= 1.0
	if Input.is_action_pressed("move_right"):
		direction.x += 1.0
	if Input.is_action_pressed("move_up"):
		direction.y -= 1.0
	if Input.is_action_pressed("move_down"):
		direction.y += 1.0
	return direction.normalized()


func set_state(next_state: StringName) -> void:
	if current_state == next_state:
		return
	var old_state: StringName = current_state
	current_state = next_state
	state_changed.emit(old_state, current_state)


func can_start_action() -> bool:
	return _is_alive() and current_state != &"dead"


func begin_skill_cooldown() -> void:
	skill_cooldown_remaining = skill_cooldown


func take_damage(amount: int, source: Node = null) -> int:
	if actor != null and actor.has_method("apply_damage"):
		return actor.apply_damage(amount, source, {"target": "player"})
	if health != null:
		return health.apply_damage(amount, source, {"target": "player"})
	return 0


func heal(amount: int, source: Node = null) -> int:
	if actor != null and actor.has_method("heal"):
		return actor.heal(amount, source)
	if health != null:
		return health.heal(amount, source)
	return 0


func add_xp(amount: int) -> bool:
	if amount <= 0:
		return false

	xp += amount
	var leveled: bool = false
	while xp >= xp_to_next_level():
		xp -= xp_to_next_level()
		level += 1
		attack_damage += 3
		skill_damage += 5
		if health != null:
			health.max_health += 10
			health.revive(health.current_health + 10)
		leveled = true
	return leveled


func xp_to_next_level() -> int:
	return 60 + (level - 1) * 40


func upgrade_weapon() -> void:
	weapon_rank += 1
	attack_damage += 5
	skill_damage += 8


func get_save_id() -> String:
	return "player"


func save_state() -> Dictionary:
	return {
		"level": level,
		"xp": xp,
		"weapon_rank": weapon_rank,
		"attack_damage": attack_damage,
		"skill_damage": skill_damage,
		"last_move_direction": {
			"x": last_move_direction.x,
			"y": last_move_direction.y,
		},
	}


func load_state(data: Dictionary, resolver: Variant = null) -> void:
	level = maxi(1, int(data.get("level", level)))
	xp = maxi(0, int(data.get("xp", xp)))
	weapon_rank = maxi(1, int(data.get("weapon_rank", weapon_rank)))
	attack_damage = maxi(1, int(data.get("attack_damage", attack_damage)))
	skill_damage = maxi(1, int(data.get("skill_damage", skill_damage)))

	var saved_direction: Dictionary = data.get("last_move_direction", {})
	last_move_direction = Vector2(
		float(saved_direction.get("x", last_move_direction.x)),
		float(saved_direction.get("y", last_move_direction.y))
	).normalized()
	if last_move_direction.length_squared() == 0.0:
		last_move_direction = Vector2.RIGHT

	set_state(&"idle" if _is_alive() else &"dead")


func _draw() -> void:
	var body_color: Color = Color(0.16, 0.45, 0.93)
	if not _is_alive():
		body_color = Color(0.18, 0.18, 0.22)

	draw_circle(Vector2.ZERO, radius, body_color)
	draw_circle(Vector2.ZERO, radius * 0.55, Color(0.52, 0.78, 1.0, 0.9))
	draw_line(Vector2.ZERO, last_move_direction * (radius + 12.0), Color.WHITE, 3.0)


func _is_alive() -> bool:
	return health != null and health.has_method("is_alive") and health.is_alive()


func _can_regen() -> bool:
	if health == null or not health.has_method("is_alive") or not health.is_alive():
		return false
	return int(health.current_health) < int(health.max_health)


func _on_died(source: Node) -> void:
	set_state(&"dead")
	can_control = false
	queue_redraw()
