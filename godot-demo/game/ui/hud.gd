extends CanvasLayer

var status_label: Label
var message_label: Label


func _ready() -> void:
	var status_panel := ColorRect.new()
	status_panel.name = "StatusPanel"
	status_panel.position = Vector2(10, 10)
	status_panel.size = Vector2(440, 136)
	status_panel.color = Color(0.02, 0.03, 0.05, 0.68)
	add_child(status_panel)

	status_label = Label.new()
	status_label.name = "Status"
	status_label.position = Vector2(18, 16)
	status_label.size = Vector2(424, 126)
	status_label.add_theme_color_override("font_color", Color(0.94, 0.96, 0.98))
	status_label.add_theme_color_override("font_outline_color", Color(0.0, 0.0, 0.0))
	status_label.add_theme_constant_override("outline_size", 3)
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	add_child(status_label)

	var message_panel := ColorRect.new()
	message_panel.name = "MessagePanel"
	message_panel.position = Vector2(10, 492)
	message_panel.size = Vector2(660, 36)
	message_panel.color = Color(0.02, 0.03, 0.05, 0.62)
	add_child(message_panel)

	message_label = Label.new()
	message_label.name = "Message"
	message_label.position = Vector2(18, 498)
	message_label.size = Vector2(640, 28)
	message_label.add_theme_color_override("font_color", Color(1.0, 0.93, 0.66))
	message_label.add_theme_color_override("font_outline_color", Color(0.0, 0.0, 0.0))
	message_label.add_theme_constant_override("outline_size", 3)
	add_child(message_label)


func update_from_game(game: Node) -> void:
	if game.player == null:
		return

	var player: Node = game.player
	var health: Node = player.health
	var inventory: Node = player.inventory
	var quest: Node = game.quest
	var lines: Array[String] = []

	lines.append("Zone: %s   HP: %d/%d   Level: %d   XP: %d/%d" % [
		game.current_zone.capitalize(),
		int(health.current_health),
		int(health.max_health),
		player.level,
		player.xp,
		player.xp_to_next_level(),
	])
	lines.append("Gold: %d   Potion: %d   Herb: %d   Weapon: +%d" % [
		int(inventory.gold),
		inventory.get_count("potion"),
		inventory.get_count("herb"),
		player.weapon_rank,
	])
	lines.append("Attack: %d   Skill: %d   Skill CD: %.1fs" % [
		player.attack_damage,
		player.skill_damage,
		player.skill_cooldown_remaining,
	])
	lines.append(quest.get_status_text())

	status_label.text = _join_lines(lines)
	message_label.text = game.message


func set_message(text: String) -> void:
	if message_label != null:
		message_label.text = text


func _join_lines(lines: Array[String]) -> String:
	var output := ""
	for line in lines:
		if not output.is_empty():
			output += "\n"
		output += line
	return output
