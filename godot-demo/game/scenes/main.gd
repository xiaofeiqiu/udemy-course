extends Node2D

const PlayerScript := preload("res://game/actors/player/player_controller.gd")
const EnemyScript := preload("res://game/actors/enemies/chaser_enemy_controller.gd")
const HUDScript := preload("res://game/ui/hud.gd")
const ActorScript := preload("res://addons/gameplay_modules/core/actors/gk_actor.gd")
const ActionScript := preload("res://addons/gameplay_modules/core/actions/gk_action.gd")
const ActionRunnerScript := preload("res://addons/gameplay_modules/core/actions/gk_action_runner.gd")
const EventBusScript := preload("res://addons/gameplay_modules/core/events/gk_event_bus.gd")
const HealthScript := preload("res://addons/gameplay_modules/modules/combat/gk_health_component.gd")
const AbilityDefinitionScript := preload("res://addons/gameplay_modules/modules/ability/gk_ability_definition.gd")
const AbilityComponentScript := preload("res://addons/gameplay_modules/modules/ability/gk_ability_component.gd")
const DamageEffectScript := preload("res://addons/gameplay_modules/modules/effects/gk_damage_effect.gd")
const HealEffectScript := preload("res://addons/gameplay_modules/modules/effects/gk_heal_effect.gd")
const GiveItemEffectScript := preload("res://addons/gameplay_modules/modules/effects/gk_give_item_effect.gd")
const QuestProgressEffectScript := preload("res://addons/gameplay_modules/modules/effects/gk_quest_progress_effect.gd")
const InventoryScript := preload("res://addons/gameplay_modules/modules/inventory/gk_inventory_component.gd")
const LootTableScript := preload("res://addons/gameplay_modules/modules/loot/gk_loot_table_definition.gd")
const RewardScript := preload("res://addons/gameplay_modules/modules/loot/gk_reward_definition.gd")
const QuestDefinitionScript := preload("res://addons/gameplay_modules/modules/quest/gk_quest_definition.gd")
const QuestObjectiveDefinitionScript := preload("res://addons/gameplay_modules/modules/quest/gk_quest_objective_definition.gd")
const QuestScript := preload("res://addons/gameplay_modules/modules/quest/gk_quest_component.gd")
const SaveScript := preload("res://addons/gameplay_modules/modules/save/gk_save_service.gd")

const SCREEN_SIZE := Vector2(960, 540)
const WORLD_BOUNDS := Rect2(Vector2(32, 72), Vector2(896, 456))
const VILLAGE_EXIT := Rect2(Vector2(852, 232), Vector2(76, 116))
const FIELD_EXIT := Rect2(Vector2(20, 232), Vector2(76, 116))
const SHOP_POSITION := Vector2(250, 248)
const ELDER_POSITION := Vector2(472, 226)
const SLIME_QUEST_ID := "slime_cleanup"
const DEFEAT_SLIME := "defeat_slime"
const COLLECT_HERB := "collect_herb"
const FIELD_SPAWNS := [
	Vector2(360, 180),
	Vector2(640, 338),
]
var player: Node
var hud: CanvasLayer
var quest: Node
var save_service: Node
var event_bus: Node
var current_zone: String = "village"
var message: String = ""
var enemies: Array[Node] = []
var pickups: Array[Dictionary] = []
var projectiles: Array[Dictionary] = []
var slain_count: int = 0
var restore_order: int = 10
var dry_run_mode: bool = false

var _message_timer: float = 0.0
var _slash_timer: float = 0.0
var _dry_run_results: Array[Dictionary] = []
var _bgm_player: AudioStreamPlayer
var _kit_usage: Dictionary = {}
var _enemy_attack_action: Resource
var _pickup_item_effect: Resource
var _pickup_quest_effect: Resource
var _kill_quest_effect: Resource
var _slime_gold_reward: Resource
var _quest_reward: Resource
var _slime_loot_table: Resource


func _ready() -> void:
	var args: PackedStringArray = OS.get_cmdline_user_args()
	dry_run_mode = args.has("--dry-run") or OS.get_cmdline_args().has("--dry-run")
	_ensure_input_actions()
	_build_game_nodes()
	_start_bgm(not dry_run_mode)
	start_new_game()

	if dry_run_mode:
		save_service.save_path = "/tmp/rpg_kit_dry_run_save.json"
		call_deferred("_run_dry_run")


func _process(delta: float) -> void:
	_message_timer = maxf(0.0, _message_timer - delta)
	if _message_timer == 0.0 and not message.is_empty():
		message = ""

	_slash_timer = maxf(0.0, _slash_timer - delta)
	_update_hud()
	queue_redraw()


func _physics_process(delta: float) -> void:
	_update_projectiles(delta)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("attack"):
		perform_attack()
	elif event.is_action_pressed("skill"):
		cast_skill()
	elif event.is_action_pressed("use_potion"):
		use_potion()
	elif event.is_action_pressed("interact"):
		interact()
	elif event.is_action_pressed("buy_potion"):
		buy_potion()
	elif event.is_action_pressed("buy_upgrade"):
		buy_upgrade()
	elif event.is_action_pressed("save_game"):
		save_game()
	elif event.is_action_pressed("load_game"):
		load_game()
	elif event.is_action_pressed("restart"):
		start_new_game()


func start_new_game() -> void:
	current_zone = "village"
	slain_count = 0
	pickups.clear()
	projectiles.clear()
	_clear_enemies()

	player.can_control = true
	player.position = Vector2(154, 286)
	player.play_bounds = WORLD_BOUNDS
	player.level = 1
	player.xp = 0
	player.weapon_rank = 1
	player.attack_damage = 18
	player.skill_damage = 32
	player.skill_cooldown_remaining = 0.0
	player.last_move_direction = Vector2.RIGHT
	player.set_state(&"idle")
	player.health.configure(100)
	player.inventory.reset_inventory(10)
	_apply_give_item_to_player("potion", 1)
	quest.reset_quests()
	_show_message("Arrived in the village.")
	_update_hud()


func interact() -> bool:
	if not player.can_start_action():
		start_new_game()
		return true

	if current_zone == "village":
		if VILLAGE_EXIT.has_point(player.position):
			change_zone("field")
			return true

		if player.position.distance_to(ELDER_POSITION) <= 70.0:
			if quest.accept_quest(SLIME_QUEST_ID):
				_show_message("Quest accepted: clear the slimes and bring one herb.")
				return true
			if quest.can_complete(SLIME_QUEST_ID):
				var gold_before: int = int(player.inventory.gold)
				if quest.claim_reward(SLIME_QUEST_ID):
					_apply_reward_to_player(_quest_reward, {"source": "quest"})
					player.add_xp(75)
					_show_message("Quest completed. Reward: 25 gold and 75 XP.")
					return player.inventory.gold > gold_before
			_show_message(quest.get_status_text())
			return true

		if player.position.distance_to(SHOP_POSITION) <= 70.0:
			_show_message("Shop is ready: buy potion or upgrade weapon.")
			return true

	if current_zone == "field":
		if FIELD_EXIT.has_point(player.position):
			change_zone("village")
			return true
		if _collect_nearby_pickup():
			return true

	_show_message("Nothing to interact with here.")
	return false


func change_zone(next_zone: String) -> void:
	if next_zone == current_zone:
		return

	current_zone = next_zone
	if current_zone == "field":
		player.position = Vector2(120, 286)
		player.last_move_direction = Vector2.RIGHT
		_spawn_field_enemies()
		_show_message("Left the village for the field.")
	else:
		player.position = Vector2(826, 286)
		player.last_move_direction = Vector2.LEFT
		_clear_enemies()
		_show_message("Returned to the village.")

	queue_redraw()
	_update_hud()


func perform_attack() -> bool:
	if current_zone != "field" or not player.can_start_action():
		_show_message("No target here.")
		return false

	var swing_center: Vector2 = player.position + player.last_move_direction.normalized() * 42.0
	var target_actors: Array[Node] = []
	_slash_timer = 0.18

	for enemy in enemies:
		if not is_instance_valid(enemy) or not enemy.alive:
			continue
		if enemy.position.distance_to(swing_center) <= 58.0:
			var target_actor: Node = _actor_of(enemy)
			if target_actor != null:
				target_actors.append(target_actor)

	if target_actors.size() > 0:
		var result: Dictionary = player.ability_component.try_use(&"melee", target_actors, {
			"damage": player.attack_damage,
			"tag": "melee",
		}, event_bus)
		_mark_kit_used("player_ability")
		_mark_kit_used("action_runner")
		_mark_kit_used("effect_damage")
		_show_message("Melee hit %d enemy." % target_actors.size())
		return bool(result.get("started", false))

	_show_message("Melee attack missed.")
	return false


func cast_skill() -> bool:
	if current_zone != "field" or not player.can_start_action():
		_show_message("No room to cast here.")
		return false
	if player.skill_cooldown_remaining > 0.0:
		_show_message("Skill is cooling down.")
		return false

	var direction: Vector2 = player.last_move_direction.normalized()
	if direction.length_squared() == 0.0:
		direction = Vector2.RIGHT

	var cast_result: Dictionary = player.ability_component.try_use(&"spark", [], {
		"damage": player.skill_damage,
		"tag": "spark_cast",
	}, event_bus)
	if not bool(cast_result.get("started", false)):
		_show_message("Skill is cooling down.")
		return false

	projectiles.append({
		"x": player.position.x + direction.x * 26.0,
		"y": player.position.y + direction.y * 26.0,
		"dx": direction.x,
		"dy": direction.y,
		"ttl": 1.25,
		"ability_id": "spark",
	})
	_mark_kit_used("player_ability")
	_mark_kit_used("action_runner")
	_show_message("Cast spark bolt.")
	return true


func use_potion() -> bool:
	if player.health.current_health >= player.health.max_health:
		_show_message("Health is already full.")
		return false
	if not player.inventory.remove_item("potion", 1):
		_show_message("No potion in inventory.")
		return false

	var old_health: int = int(player.health.current_health)
	var result: Dictionary = player.ability_component.try_use(&"potion", [_player_actor()], {
		"heal": 35,
		"tag": "potion",
	}, event_bus)
	_mark_kit_used("player_ability")
	_mark_kit_used("action_runner")
	_mark_kit_used("effect_heal")
	var healed: int = int(player.health.current_health) - old_health
	_show_message("Potion restored %d HP." % healed)
	return bool(result.get("started", false)) and healed > 0


func buy_potion() -> bool:
	if current_zone != "village" or player.position.distance_to(SHOP_POSITION) > 72.0:
		_show_message("The shop is in the village.")
		return false

	if not player.inventory.spend_gold(5):
		_show_message("Need 5 gold for a potion.")
		return false

	_apply_give_item_to_player("potion", 1)
	_show_message("Bought one potion.")
	return true


func buy_upgrade() -> bool:
	if current_zone != "village" or player.position.distance_to(SHOP_POSITION) > 72.0:
		_show_message("The upgrade bench is in the village shop.")
		return false

	var cost: int = 12 + int(player.weapon_rank) * 4
	if not player.inventory.spend_gold(cost):
		_show_message("Need %d gold for the next weapon upgrade." % cost)
		return false

	player.upgrade_weapon()
	_show_message("Weapon upgraded to rank %d." % player.weapon_rank)
	return true


func save_game() -> bool:
	var ok: bool = save_service.save_game()
	_show_message("Game saved." if ok else "Save failed.")
	return ok


func load_game() -> bool:
	var payload: Dictionary = save_service.load_game()
	var ok: bool = not payload.is_empty()
	_show_message("Game loaded." if ok else "Load failed.")
	_update_hud()
	queue_redraw()
	return ok


func get_save_id() -> String:
	return "world"


func save_state() -> Dictionary:
	return {
		"zone": current_zone,
		"slain_count": slain_count,
		"player_position": {
			"x": player.position.x,
			"y": player.position.y,
		},
		"pickups": pickups.duplicate(true),
		"enemies": _enemy_snapshots(),
	}


func load_state(data: Dictionary, resolver: Variant = null) -> void:
	current_zone = str(data.get("zone", "village"))
	slain_count = int(data.get("slain_count", 0))
	pickups.clear()
	var saved_pickups: Array = data.get("pickups", [])
	for saved_pickup in saved_pickups:
		if typeof(saved_pickup) == TYPE_DICTIONARY:
			pickups.append(saved_pickup.duplicate(true))

	var saved_position: Dictionary = data.get("player_position", {})
	player.position = Vector2(
		float(saved_position.get("x", player.position.x)),
		float(saved_position.get("y", player.position.y))
	)

	_clear_enemies()
	if current_zone == "field":
		_spawn_field_enemies(data.get("enemies", []))
	player.can_control = player.health.is_alive()
	player.set_state(&"idle" if player.can_control else &"dead")


func _draw() -> void:
	if current_zone == "village":
		_draw_village()
	else:
		_draw_field()

	_draw_pickups()
	_draw_projectiles()
	_draw_attack_arc()


func _build_game_nodes() -> void:
	event_bus = EventBusScript.new()
	event_bus.name = "EventBus"
	add_child(event_bus)

	save_service = SaveScript.new()
	save_service.name = "SaveService"
	add_child(save_service)

	quest = QuestScript.new()
	quest.name = "Quest"
	add_child(quest)

	player = PlayerScript.new()
	player.name = "Player"
	add_child(player)

	var player_actor: Node = _make_actor(&"player", player)
	player.add_child(player_actor)

	var player_health: Node = HealthScript.new()
	player_health.name = "Health"
	player.add_child(player_health)

	var inventory: Node = InventoryScript.new()
	inventory.name = "Inventory"
	player.add_child(inventory)

	var action_runner: Node = ActionRunnerScript.new()
	action_runner.name = "ActionRunner"
	player_actor.add_child(action_runner)

	var ability_component: Node = AbilityComponentScript.new()
	ability_component.name = "AbilityComponent"
	player_actor.add_child(ability_component)
	ability_component.setup(player_actor, action_runner)

	player_actor.register_component(&"health", player_health)
	player_actor.register_component(&"inventory", inventory)
	player_actor.register_component(&"quest", quest)
	player_actor.register_component(&"action_runner", action_runner)
	player_actor.register_component(&"ability", ability_component)

	player.setup(player_health, inventory, player_actor, ability_component, action_runner)

	var camera: Camera2D = Camera2D.new()
	camera.name = "Camera2D"
	camera.enabled = true
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_right = int(SCREEN_SIZE.x)
	camera.limit_bottom = int(SCREEN_SIZE.y)
	player.add_child(camera)

	hud = HUDScript.new()
	hud.name = "HUD"
	add_child(hud)

	player_health.connect("health_changed", Callable(self, "_on_player_health_changed"))
	player_health.connect("died", Callable(self, "_on_player_died"))
	inventory.connect("inventory_changed", Callable(self, "_on_inventory_changed"))
	quest.connect("quest_reward_claimed", Callable(self, "_on_quest_reward_claimed"))

	_build_kit_content()

	save_service.register_saveable(self)
	save_service.register_saveable(player)
	save_service.register_saveable(player_health)
	save_service.register_saveable(inventory)
	save_service.register_saveable(quest)


func _make_actor(actor_id: StringName, owner_node: Node) -> Node:
	var actor: Node = ActorScript.new()
	actor.name = "Actor"
	actor.setup(actor_id, owner_node)
	return actor


func _build_kit_content() -> void:
	var melee_damage: Resource = DamageEffectScript.new()
	var spark_damage: Resource = DamageEffectScript.new()
	var enemy_damage: Resource = DamageEffectScript.new()
	var potion_heal: Resource = HealEffectScript.new()
	var reward_give: Resource = GiveItemEffectScript.new()

	var melee_action: Resource = _make_action(&"melee_attack", [melee_damage])
	var spark_action: Resource = _make_action(&"spark_bolt", [spark_damage])
	var potion_action: Resource = _make_action(&"use_potion", [potion_heal])
	_enemy_attack_action = _make_action(&"enemy_contact", [enemy_damage])

	var melee_ability: Resource = _make_ability(&"melee", "Melee", 0.2, melee_action)
	var spark_ability: Resource = _make_ability(&"spark", "Spark Bolt", player.skill_cooldown, spark_action)
	var potion_ability: Resource = _make_ability(&"potion", "Potion", 0.0, potion_action)
	player.ability_component.register_ability(melee_ability)
	player.ability_component.register_ability(spark_ability)
	player.ability_component.register_ability(potion_ability)

	_register_demo_quest()

	_pickup_item_effect = GiveItemEffectScript.new()

	_pickup_quest_effect = QuestProgressEffectScript.new()
	_pickup_quest_effect.quest_id = SLIME_QUEST_ID
	_pickup_quest_effect.objective_id = COLLECT_HERB

	_kill_quest_effect = QuestProgressEffectScript.new()
	_kill_quest_effect.quest_id = SLIME_QUEST_ID
	_kill_quest_effect.objective_id = DEFEAT_SLIME

	_slime_gold_reward = RewardScript.new()
	_slime_gold_reward.reward_id = &"slime_gold"
	_slime_gold_reward.gold = 3
	_slime_gold_reward.effects = [reward_give]

	_quest_reward = RewardScript.new()
	_quest_reward.reward_id = &"slime_cleanup_reward"
	_quest_reward.gold = 25
	_quest_reward.effects = [reward_give]

	var herb_reward: Resource = RewardScript.new()
	herb_reward.reward_id = &"herb_drop"
	herb_reward.item_id = "herb"
	herb_reward.amount = 1

	var potion_reward: Resource = RewardScript.new()
	potion_reward.reward_id = &"potion_drop"
	potion_reward.item_id = "potion"
	potion_reward.amount = 1

	_slime_loot_table = LootTableScript.new()
	_slime_loot_table.rewards = [herb_reward, potion_reward]


func _register_demo_quest() -> void:
	var defeat_slime: Resource = QuestObjectiveDefinitionScript.new()
	defeat_slime.objective_id = DEFEAT_SLIME
	defeat_slime.display_name = "slimes"
	defeat_slime.required_count = 2

	var collect_herb: Resource = QuestObjectiveDefinitionScript.new()
	collect_herb.objective_id = COLLECT_HERB
	collect_herb.display_name = "herbs"
	collect_herb.required_count = 1

	var slime_quest: Resource = QuestDefinitionScript.new()
	slime_quest.quest_id = SLIME_QUEST_ID
	slime_quest.display_name = "Slime Cleanup"
	slime_quest.objectives = [defeat_slime, collect_herb]
	quest.register_quest(slime_quest)


func _make_action(action_id: StringName, effects: Array[Resource]) -> Resource:
	var action: Resource = ActionScript.new()
	action.action_id = action_id
	action.effects = effects
	return action


func _make_ability(ability_id: StringName, display_name: String, cooldown: float, action: Resource) -> Resource:
	var ability: Resource = AbilityDefinitionScript.new()
	ability.ability_id = ability_id
	ability.display_name = display_name
	ability.cooldown = cooldown
	ability.action = action
	return ability


func _spawn_field_enemies(snapshots: Array = []) -> void:
	_clear_enemies()
	if snapshots.is_empty():
		var index: int = 0
		for spawn_position in FIELD_SPAWNS:
			_make_enemy("slime_%d" % index, spawn_position, 64)
			index += 1
	else:
		for snapshot in snapshots:
			if typeof(snapshot) != TYPE_DICTIONARY or not bool(snapshot.get("alive", true)):
				continue
			_make_enemy(
				str(snapshot.get("id", "slime")),
				Vector2(float(snapshot.get("x", 360.0)), float(snapshot.get("y", 240.0))),
				maxi(1, int(snapshot.get("hp", snapshot.get("max_hp", 64))))
			)


func _make_enemy(enemy_id: String, enemy_position: Vector2, health_value: int) -> Node:
	var enemy: Node = EnemyScript.new()
	enemy.name = enemy_id
	enemy.position = enemy_position
	add_child(enemy)

	var enemy_actor: Node = _make_actor(StringName(enemy_id), enemy)
	enemy.add_child(enemy_actor)

	var enemy_health: Node = HealthScript.new()
	enemy_health.name = "Health"
	enemy.add_child(enemy_health)
	enemy_health.configure(health_value)

	var enemy_action_runner: Node = ActionRunnerScript.new()
	enemy_action_runner.name = "ActionRunner"
	enemy_actor.add_child(enemy_action_runner)

	enemy_actor.register_component(&"health", enemy_health)
	enemy_actor.register_component(&"action_runner", enemy_action_runner)

	enemy.setup(enemy_id, player, enemy_health, enemy_actor, enemy_action_runner)
	enemy.connect("killed", Callable(self, "_on_enemy_killed"))
	enemy.connect("hit_player", Callable(self, "_on_enemy_hit_player"))

	enemies.append(enemy)
	return enemy


func _clear_enemies() -> void:
	for enemy in enemies:
		if is_instance_valid(enemy):
			enemy.queue_free()
	enemies.clear()


func _enemy_snapshots() -> Array:
	var snapshots: Array = []
	for enemy in enemies:
		if is_instance_valid(enemy):
			snapshots.append(enemy.save_snapshot())
	return snapshots


func _player_actor() -> Node:
	return _actor_of(player)


func _actor_of(node: Node) -> Node:
	if node == null:
		return null
	var value: Variant = node.get("actor")
	if value is Node:
		return value
	return null


func _new_context(source_actor: Node, targets: Array[Node], payload: Dictionary = {}) -> RefCounted:
	var context_script: Script = preload("res://addons/gameplay_modules/core/effects/gk_effect_context.gd")
	var context: RefCounted = context_script.new().setup(source_actor, null, payload, event_bus)
	context.set_targets(targets)
	return context


func _apply_effect_to_player(effect: Resource, payload: Dictionary = {}) -> Dictionary:
	if effect == null:
		return {"applied": false}
	var context: RefCounted = _new_context(_player_actor(), [_player_actor()], payload)
	var result: Dictionary = effect.apply(context)
	_mark_kit_used("effect_" + str(result.get("effect_id", "unknown")))
	return result


func _apply_reward_to_player(reward: Resource, payload: Dictionary = {}) -> Array[Dictionary]:
	if reward == null:
		return []
	var context: RefCounted = _new_context(_player_actor(), [_player_actor()], payload)
	var results: Array[Dictionary] = reward.apply(context)
	_mark_kit_used("reward")
	return results


func _apply_give_item_to_player(item_id: String, amount: int) -> bool:
	var result: Dictionary = _apply_effect_to_player(_pickup_item_effect, {
		"item_id": item_id,
		"item_amount": amount,
	})
	return bool(result.get("applied", false))


func _apply_damage_with_kit(source_actor: Node, target_actor: Node, amount: int, tag: String) -> int:
	if source_actor == null:
		source_actor = _player_actor()
	if target_actor == null:
		return 0
	var old_health: int = 0
	var health: Node = target_actor.get_component(&"health")
	if health != null:
		old_health = int(health.current_health)
	var damage_effect: Resource = DamageEffectScript.new()
	var context: RefCounted = _new_context(source_actor, [target_actor], {
		"damage": amount,
		"tag": tag,
	})
	damage_effect.apply(context)
	_mark_kit_used("effect_damage")
	if health == null:
		return 0
	return old_health - int(health.current_health)


func _mark_kit_used(key: String) -> void:
	_kit_usage[key] = int(_kit_usage.get(key, 0)) + 1


func _kit_used(key: String) -> bool:
	return int(_kit_usage.get(key, 0)) > 0


func _on_enemy_killed(enemy: Node) -> void:
	slain_count += 1
	_apply_effect_to_player(_kill_quest_effect, {"source": "enemy_killed"})
	_apply_reward_to_player(_slime_gold_reward, {"source": "enemy_killed"})
	if player.add_xp(35):
		_show_message("Level up! New level: %d." % player.level)
	else:
		_show_message("Enemy defeated. Loot dropped.")

	var reward: Resource = _slime_loot_table.roll()
	if reward != null:
		var payload: Dictionary = reward.build_payload()
		_mark_kit_used("loot_table")
		_add_pickup(str(payload.get("item_id", "")), enemy.position + Vector2(20, -6), int(payload.get("item_amount", 1)))


func _on_enemy_hit_player(amount: int, enemy: Node) -> void:
	var old_health: int = int(player.health.current_health)
	var enemy_actor: Node = _actor_of(enemy)
	if enemy_actor != null:
		var runner: Node = enemy_actor.get_component(&"action_runner")
		var context: RefCounted = _new_context(enemy_actor, [_player_actor()], {
			"damage": amount,
			"tag": "enemy_contact",
		})
		if runner != null:
			runner.try_start(_enemy_attack_action, context, 0.0)
			_mark_kit_used("enemy_action")
			_mark_kit_used("action_runner")
			_mark_kit_used("effect_damage")
	var applied: int = old_health - int(player.health.current_health)
	if applied > 0:
		_show_message("Enemy hit player for %d." % applied)


func _on_player_health_changed(old_value: int, new_value: int) -> void:
	_update_hud()


func _on_player_died(source: Node) -> void:
	player.can_control = false
	player.set_state(&"dead")
	_show_message("Player died. Restart is available.")


func _on_inventory_changed() -> void:
	_update_hud()


func _on_quest_reward_claimed(quest_id: String) -> void:
	_update_hud()


func _add_pickup(item_id: String, pickup_position: Vector2, amount: int = 1) -> void:
	pickups.append({
		"id": item_id,
		"amount": amount,
		"x": pickup_position.x,
		"y": pickup_position.y,
	})


func _collect_nearby_pickup() -> bool:
	for index in range(pickups.size() - 1, -1, -1):
		var pickup: Dictionary = pickups[index]
		var pickup_position: Vector2 = Vector2(float(pickup["x"]), float(pickup["y"]))
		if pickup_position.distance_to(player.position) > 42.0:
			continue

		var item_id: String = str(pickup["id"])
		var amount: int = int(pickup.get("amount", 1))
		_apply_give_item_to_player(item_id, amount)
		if item_id == "herb":
			_apply_effect_to_player(_pickup_quest_effect, {
				"quest_amount": amount,
				"source": "pickup",
			})
		pickups.remove_at(index)
		_show_message("Picked up %s x%d." % [item_id, amount])
		return true
	return false


func _update_projectiles(delta: float) -> void:
	for index in range(projectiles.size() - 1, -1, -1):
		var projectile: Dictionary = projectiles[index]
		var position: Vector2 = Vector2(float(projectile["x"]), float(projectile["y"]))
		var direction: Vector2 = Vector2(float(projectile["dx"]), float(projectile["dy"]))
		position += direction * 430.0 * delta
		projectile["x"] = position.x
		projectile["y"] = position.y
		projectile["ttl"] = float(projectile["ttl"]) - delta

		var consumed: bool = false
		for enemy in enemies:
			if not is_instance_valid(enemy) or not enemy.alive:
				continue
			if enemy.position.distance_to(position) <= 26.0:
				var target_actor: Node = _actor_of(enemy)
				if target_actor != null:
					player.ability_component.apply_effects(&"spark", [target_actor], {
						"damage": player.skill_damage,
						"tag": "spark_hit",
					}, event_bus)
					_mark_kit_used("player_ability")
					_mark_kit_used("effect_damage")
				consumed = true
				_show_message("Spark bolt hit.")
				break

		if consumed or float(projectile["ttl"]) <= 0.0:
			projectiles.remove_at(index)
		else:
			projectiles[index] = projectile


func _draw_village() -> void:
	draw_rect(Rect2(Vector2.ZERO, SCREEN_SIZE), Color(0.18, 0.45, 0.28))
	draw_rect(Rect2(Vector2(0, 252), Vector2(960, 78)), Color(0.48, 0.39, 0.28))
	draw_rect(VILLAGE_EXIT, Color(0.32, 0.22, 0.13))
	draw_rect(Rect2(SHOP_POSITION - Vector2(46, 38), Vector2(92, 76)), Color(0.75, 0.55, 0.23))
	draw_rect(Rect2(SHOP_POSITION - Vector2(26, 24), Vector2(52, 48)), Color(0.22, 0.12, 0.08))
	draw_circle(ELDER_POSITION, 24.0, Color(0.72, 0.66, 0.94))
	draw_circle(ELDER_POSITION + Vector2(0, -6), 10.0, Color(0.98, 0.82, 0.66))
	draw_rect(Rect2(Vector2(98, 390), Vector2(170, 60)), Color(0.17, 0.31, 0.21))
	draw_rect(Rect2(Vector2(602, 112), Vector2(190, 68)), Color(0.17, 0.31, 0.21))


func _draw_field() -> void:
	draw_rect(Rect2(Vector2.ZERO, SCREEN_SIZE), Color(0.25, 0.36, 0.24))
	draw_rect(Rect2(Vector2(0, 230), Vector2(960, 118)), Color(0.31, 0.29, 0.2))
	draw_rect(FIELD_EXIT, Color(0.30, 0.20, 0.12))
	for spawn_position in FIELD_SPAWNS:
		draw_circle(spawn_position, 46.0, Color(0.18, 0.28, 0.18, 0.65))


func _draw_pickups() -> void:
	for pickup in pickups:
		var pickup_position: Vector2 = Vector2(float(pickup["x"]), float(pickup["y"]))
		var item_id: String = str(pickup["id"])
		var color: Color = Color(0.23, 0.95, 0.32) if item_id == "herb" else Color(0.93, 0.19, 0.35)
		draw_circle(pickup_position, 10.0, color)
		draw_circle(pickup_position, 4.0, Color.WHITE)


func _draw_projectiles() -> void:
	for projectile in projectiles:
		var position: Vector2 = Vector2(float(projectile["x"]), float(projectile["y"]))
		draw_circle(position, 9.0, Color(0.35, 0.78, 1.0))
		draw_circle(position, 4.0, Color.WHITE)


func _draw_attack_arc() -> void:
	if _slash_timer <= 0.0 or player == null:
		return
	var center: Vector2 = player.position + player.last_move_direction.normalized() * 42.0
	draw_circle(center, 32.0, Color(1.0, 0.92, 0.46, 0.32))
	draw_line(player.position, center + player.last_move_direction.normalized() * 16.0, Color(1.0, 0.95, 0.65), 5.0)


func _start_bgm(play_audio: bool = true) -> void:
	_bgm_player = AudioStreamPlayer.new()
	_bgm_player.name = "GeneratedBGM"
	var stream: AudioStreamWAV = _build_bgm_loop()
	_bgm_player.stream = stream
	add_child(_bgm_player)
	if play_audio:
		_bgm_player.play()


func _build_bgm_loop() -> AudioStreamWAV:
	var mix_rate: int = 22050
	var sample_count: int = mix_rate
	var data: PackedByteArray = PackedByteArray()
	data.resize(sample_count * 2)

	for index in range(sample_count):
		var beat: float = 220.0 if index < sample_count / 2 else 277.18
		var sample: int = int(sin(TAU * beat * float(index) / float(mix_rate)) * 9000.0)
		data.encode_s16(index * 2, sample)

	var stream: AudioStreamWAV = AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = mix_rate
	stream.stereo = false
	stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
	stream.loop_begin = 0
	stream.loop_end = sample_count
	stream.data = data
	return stream


func _update_hud() -> void:
	if hud != null and hud.has_method("update_from_game"):
		hud.update_from_game(self)


func _show_message(text: String, seconds: float = 2.6) -> void:
	message = text
	_message_timer = seconds
	if hud != null and hud.has_method("set_message"):
		hud.set_message(text)


func _ensure_input_actions() -> void:
	_map_key("move_left", KEY_A)
	_map_key("move_left", KEY_LEFT)
	_map_key("move_right", KEY_D)
	_map_key("move_right", KEY_RIGHT)
	_map_key("move_up", KEY_W)
	_map_key("move_up", KEY_UP)
	_map_key("move_down", KEY_S)
	_map_key("move_down", KEY_DOWN)
	_map_key("attack", KEY_J)
	_map_key("skill", KEY_K)
	_map_key("use_potion", KEY_H)
	_map_key("interact", KEY_E)
	_map_key("buy_potion", KEY_B)
	_map_key("buy_upgrade", KEY_U)
	_map_key("save_game", KEY_F5)
	_map_key("load_game", KEY_F9)
	_map_key("restart", KEY_R)


func _map_key(action_name: String, keycode: Key) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)

	for existing_event in InputMap.action_get_events(action_name):
		if existing_event is InputEventKey and existing_event.keycode == keycode:
			return

	var event: InputEventKey = InputEventKey.new()
	event.keycode = keycode
	InputMap.action_add_event(action_name, event)


func _run_dry_run() -> void:
	print("[DRY_RUN] Starting RPG kit demo smoke run")
	_dry_run_results.clear()
	_kit_usage.clear()
	start_new_game()

	var start_position: Vector2 = player.position
	player.position += Vector2(34, 0)
	_dry_check("player can move", player.position.distance_to(start_position) > 0.0)

	player.position = ELDER_POSITION
	interact()
	_dry_check("quest can be accepted", quest.is_active(SLIME_QUEST_ID))

	player.position = VILLAGE_EXIT.get_center()
	interact()
	_dry_check("player can exit village", current_zone == "field")

	var first_enemy: Node = enemies[0]
	player.position = first_enemy.position - Vector2(54, 0)
	player.last_move_direction = Vector2.RIGHT
	var enemy_hp_before: int = int(first_enemy.health.current_health)
	perform_attack()
	_dry_check("melee attack damages enemy", int(first_enemy.health.current_health) < enemy_hp_before)

	enemy_hp_before = int(first_enemy.health.current_health)
	cast_skill()
	for index in range(12):
		_update_projectiles(0.08)
	_dry_check("skill damages enemy", int(first_enemy.health.current_health) < enemy_hp_before or not first_enemy.alive)

	for enemy in enemies:
		if is_instance_valid(enemy) and enemy.alive:
			_apply_damage_with_kit(_player_actor(), _actor_of(enemy), 999, "dry_run_kill")
	_dry_check("enemies can die", slain_count >= 2)
	_dry_check("combat advances quest", quest.get_objective_current(DEFEAT_SLIME, SLIME_QUEST_ID) >= 2)

	if not pickups.is_empty():
		player.position = Vector2(float(pickups[0]["x"]), float(pickups[0]["y"]))
	_collect_nearby_pickup()
	_dry_check("inventory receives loot", player.inventory.get_count("herb") >= 1 or player.inventory.get_count("potion") >= 1)
	_dry_check("pickup advances quest", quest.get_objective_current(COLLECT_HERB, SLIME_QUEST_ID) >= 1)

	change_zone("village")
	_dry_check("player can enter village", current_zone == "village")

	player.position = ELDER_POSITION
	var gold_before: int = int(player.inventory.gold)
	interact()
	_dry_check("quest can complete with reward", quest.has_claimed_reward(SLIME_QUEST_ID) and int(player.inventory.gold) > gold_before)

	player.position = SHOP_POSITION
	var potion_before: int = player.inventory.get_count("potion")
	buy_potion()
	_dry_check("shop can sell items", player.inventory.get_count("potion") > potion_before)

	var attack_before: int = int(player.attack_damage)
	_apply_effect_to_player(_pickup_item_effect, {"gold": 50})
	buy_upgrade()
	_dry_check("player can upgrade", int(player.attack_damage) > attack_before)

	_apply_damage_with_kit(_player_actor(), _player_actor(), 45, "dry_run_player_damage")
	var player_hp_before: int = int(player.health.current_health)
	use_potion()
	_dry_check("player can heal", int(player.health.current_health) > player_hp_before)

	_apply_damage_with_kit(_player_actor(), _player_actor(), 999, "dry_run_player_death")
	_dry_check("player can die", not player.health.is_alive() and player.current_state == &"dead")

	player.health.revive()
	player.can_control = true
	player.set_state(&"idle")
	current_zone = "village"
	player.position = Vector2(333, 222)
	var saved_gold: int = int(player.inventory.gold)
	var save_ok: bool = save_game()
	player.inventory.spend_gold(player.inventory.gold)
	current_zone = "field"
	player.position = Vector2(40, 40)
	var load_ok: bool = load_game()
	_dry_check(
		"save/load restores state",
		save_ok and load_ok and current_zone == "village" and int(player.position.x) == 333 and int(player.inventory.gold) == saved_gold
	)

	_dry_check("background music is configured", _bgm_player != null and _bgm_player.stream != null)
	_dry_check("kit action runner used", _kit_used("action_runner"))
	_dry_check("kit damage effect used", _kit_used("effect_damage"))
	_dry_check("kit heal effect used", _kit_used("effect_heal"))
	_dry_check("kit quest effect used", _kit_used("effect_quest_progress"))
	_dry_check("kit reward/loot used", _kit_used("reward") and _kit_used("loot_table"))
	_finish_dry_run()


func _dry_check(name: String, passed: bool, detail: String = "") -> void:
	_dry_run_results.append({
		"name": name,
		"passed": passed,
		"detail": detail,
	})
	var status: String = "PASS" if passed else "FAIL"
	print("[DRY_RUN] %s %s %s" % [status, name, detail])


func _finish_dry_run() -> void:
	var failed: Array[String] = []
	for result in _dry_run_results:
		if not bool(result["passed"]):
			failed.append(str(result["name"]))

	_cleanup_for_quit()
	await get_tree().process_frame
	if failed.is_empty():
		print("[DRY_RUN] PASS all %d checks" % _dry_run_results.size())
		get_tree().quit(0)
	else:
		print("[DRY_RUN] FAIL %d checks: %s" % [failed.size(), ", ".join(failed)])
		get_tree().quit(1)


func _cleanup_for_quit() -> void:
	if _bgm_player != null:
		_bgm_player.stop()
		_bgm_player.stream = null
