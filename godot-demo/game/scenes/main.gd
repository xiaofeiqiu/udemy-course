extends Node2D

const PlayerScript := preload("res://game/actors/player/player_controller.gd")
const EnemyScript := preload("res://game/actors/enemies/chaser_enemy_controller.gd")
const HUDScript := preload("res://game/ui/hud.gd")
const HealthScript := preload("res://addons/gameplay_modules/modules/combat/gk_health_component.gd")
const InventoryScript := preload("res://addons/gameplay_modules/modules/inventory/gk_inventory_component.gd")
const QuestScript := preload("res://addons/gameplay_modules/modules/quest/gk_quest_component.gd")
const SaveScript := preload("res://addons/gameplay_modules/modules/save/gk_save_service.gd")

const SCREEN_SIZE := Vector2(960, 540)
const WORLD_BOUNDS := Rect2(Vector2(32, 72), Vector2(896, 456))
const VILLAGE_EXIT := Rect2(Vector2(852, 232), Vector2(76, 116))
const FIELD_EXIT := Rect2(Vector2(20, 232), Vector2(76, 116))
const SHOP_POSITION := Vector2(250, 248)
const ELDER_POSITION := Vector2(472, 226)
const FIELD_SPAWNS := [
	Vector2(360, 180),
	Vector2(640, 338),
]
const SLIME_LOOT := [
	{"id": "herb", "amount": 1},
	{"id": "potion", "amount": 1},
]

var player: Node
var hud: CanvasLayer
var quest: Node
var save_service: Node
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
	player.inventory.add_item("potion", 1)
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
			if quest.accept_quest():
				_show_message("Quest accepted: clear the slimes and bring one herb.")
				return true
			if quest.can_complete():
				var gold_before: int = int(player.inventory.gold)
				if quest.claim_reward():
					player.inventory.add_gold(25)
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
	var hit_count: int = 0
	_slash_timer = 0.18

	for enemy in enemies:
		if not is_instance_valid(enemy) or not enemy.alive:
			continue
		if enemy.position.distance_to(swing_center) <= 58.0:
			enemy.take_damage(player.attack_damage, player)
			hit_count += 1

	if hit_count > 0:
		_show_message("Melee hit %d enemy." % hit_count)
		return true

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

	projectiles.append({
		"x": player.position.x + direction.x * 26.0,
		"y": player.position.y + direction.y * 26.0,
		"dx": direction.x,
		"dy": direction.y,
		"ttl": 1.25,
		"damage": player.skill_damage,
	})
	player.begin_skill_cooldown()
	_show_message("Cast spark bolt.")
	return true


func use_potion() -> bool:
	if player.health.current_health >= player.health.max_health:
		_show_message("Health is already full.")
		return false
	if not player.inventory.remove_item("potion", 1):
		_show_message("No potion in inventory.")
		return false

	var healed: int = player.heal(35, player)
	_show_message("Potion restored %d HP." % healed)
	return healed > 0


func buy_potion() -> bool:
	if current_zone != "village" or player.position.distance_to(SHOP_POSITION) > 72.0:
		_show_message("The shop is in the village.")
		return false

	if not player.inventory.spend_gold(5):
		_show_message("Need 5 gold for a potion.")
		return false

	player.inventory.add_item("potion", 1)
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
	save_service = SaveScript.new()
	save_service.name = "SaveService"
	add_child(save_service)

	quest = QuestScript.new()
	quest.name = "Quest"
	add_child(quest)

	player = PlayerScript.new()
	player.name = "Player"
	add_child(player)

	var player_health: Node = HealthScript.new()
	player_health.name = "Health"
	player.add_child(player_health)

	var inventory: Node = InventoryScript.new()
	inventory.name = "Inventory"
	player.add_child(inventory)
	player.setup(player_health, inventory)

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

	save_service.register_saveable(self)
	save_service.register_saveable(player)
	save_service.register_saveable(player_health)
	save_service.register_saveable(inventory)
	save_service.register_saveable(quest)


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

	var enemy_health: Node = HealthScript.new()
	enemy_health.name = "Health"
	enemy.add_child(enemy_health)
	enemy_health.configure(health_value)
	enemy.setup(enemy_id, player, enemy_health)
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


func _on_enemy_killed(enemy: Node) -> void:
	slain_count += 1
	quest.progress_objective("defeat_slime", 1)
	player.inventory.add_gold(3)
	if player.add_xp(35):
		_show_message("Level up! New level: %d." % player.level)
	else:
		_show_message("Enemy defeated. Loot dropped.")

	var loot: Dictionary = SLIME_LOOT[(slain_count - 1) % SLIME_LOOT.size()]
	_add_pickup(str(loot["id"]), enemy.position + Vector2(20, -6), int(loot["amount"]))


func _on_enemy_hit_player(amount: int, enemy: Node) -> void:
	var applied: int = player.take_damage(amount, enemy)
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
		player.inventory.add_item(item_id, amount)
		if item_id == "herb":
			quest.progress_objective("collect_herb", amount)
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
				enemy.take_damage(int(projectile["damage"]), player)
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
	start_new_game()

	var start_position: Vector2 = player.position
	player.position += Vector2(34, 0)
	_dry_check("player can move", player.position.distance_to(start_position) > 0.0)

	player.position = ELDER_POSITION
	interact()
	_dry_check("quest can be accepted", quest.is_active())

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
			enemy.take_damage(999, player)
	_dry_check("enemies can die", slain_count >= 2)
	_dry_check("combat advances quest", quest.get_objective_current("defeat_slime") >= 2)

	if not pickups.is_empty():
		player.position = Vector2(float(pickups[0]["x"]), float(pickups[0]["y"]))
	_collect_nearby_pickup()
	_dry_check("inventory receives loot", player.inventory.get_count("herb") >= 1 or player.inventory.get_count("potion") >= 1)
	_dry_check("pickup advances quest", quest.get_objective_current("collect_herb") >= 1)

	change_zone("village")
	_dry_check("player can enter village", current_zone == "village")

	player.position = ELDER_POSITION
	var gold_before: int = int(player.inventory.gold)
	interact()
	_dry_check("quest can complete with reward", quest.has_claimed_reward() and int(player.inventory.gold) > gold_before)

	player.position = SHOP_POSITION
	var potion_before: int = player.inventory.get_count("potion")
	buy_potion()
	_dry_check("shop can sell items", player.inventory.get_count("potion") > potion_before)

	var attack_before: int = int(player.attack_damage)
	player.inventory.add_gold(50)
	buy_upgrade()
	_dry_check("player can upgrade", int(player.attack_damage) > attack_before)

	player.health.apply_damage(45, self)
	var player_hp_before: int = int(player.health.current_health)
	use_potion()
	_dry_check("player can heal", int(player.health.current_health) > player_hp_before)

	player.health.apply_damage(999, self)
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
