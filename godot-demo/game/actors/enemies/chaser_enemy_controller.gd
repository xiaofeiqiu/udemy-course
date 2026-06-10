extends CharacterBody2D

signal killed(enemy: Node)
signal hit_player(amount: int, enemy: Node)

@export var move_speed: float = 145.0
@export var attack_range: float = 38.0
@export var attack_cooldown: float = 1.0
@export var contact_damage: int = 8
@export var radius: float = 16.0

var enemy_id: String = "slime"
var target: Node
var health: Node
var actor: Node
var action_runner: Node
var alive: bool = true
var attack_cooldown_remaining: float = 0.0
var current_state: StringName = &"idle"


func setup(new_enemy_id: String, chase_target: Node, health_component: Node, actor_node: Node = null, action_runner_node: Node = null) -> void:
	enemy_id = new_enemy_id
	target = chase_target
	health = health_component
	actor = actor_node
	action_runner = action_runner_node
	alive = true
	set_physics_process(true)

	if health != null and health.has_signal("died"):
		var callable := Callable(self, "_on_died")
		if not health.is_connected("died", callable):
			health.connect("died", callable)


func _physics_process(delta: float) -> void:
	if action_runner != null and action_runner.has_method("tick"):
		action_runner.tick(delta)
	if not alive or target == null:
		velocity = Vector2.ZERO
		queue_redraw()
		return

	attack_cooldown_remaining = maxf(0.0, attack_cooldown_remaining - delta)
	var to_target: Vector2 = target.position - position
	var distance: float = to_target.length()

	if distance > attack_range:
		current_state = &"chase"
		velocity = to_target.normalized() * move_speed
		move_and_slide()
	else:
		current_state = &"attack"
		velocity = Vector2.ZERO
		try_attack()

	queue_redraw()


func try_attack() -> bool:
	if not alive or attack_cooldown_remaining > 0.0:
		return false

	attack_cooldown_remaining = attack_cooldown
	hit_player.emit(contact_damage, self)
	return true


func take_damage(amount: int, source: Node = null) -> int:
	if actor != null and actor.has_method("apply_damage"):
		return actor.apply_damage(amount, source, {"enemy_id": enemy_id})
	if health != null:
		return health.apply_damage(amount, source, {"enemy_id": enemy_id})
	return 0


func save_snapshot() -> Dictionary:
	return {
		"id": enemy_id,
		"x": position.x,
		"y": position.y,
		"hp": int(health.current_health) if health != null else 0,
		"max_hp": int(health.max_health) if health != null else 1,
		"alive": alive,
	}


func _draw() -> void:
	if not alive:
		return

	draw_circle(Vector2.ZERO, radius, Color(0.74, 0.19, 0.19))
	draw_circle(Vector2(-5, -5), 3.0, Color(1.0, 0.76, 0.64))
	draw_circle(Vector2(5, -5), 3.0, Color(1.0, 0.76, 0.64))

	if health != null:
		var max_health: float = maxf(1.0, float(health.max_health))
		var ratio: float = clampf(float(health.current_health) / max_health, 0.0, 1.0)
		draw_rect(Rect2(Vector2(-18, -28), Vector2(36, 5)), Color(0.12, 0.04, 0.04))
		draw_rect(Rect2(Vector2(-18, -28), Vector2(36 * ratio, 5)), Color(0.9, 0.16, 0.12))


func _on_died(source: Node) -> void:
	if not alive:
		return
	alive = false
	current_state = &"dead"
	visible = false
	set_physics_process(false)
	killed.emit(self)
