extends SceneTree
## The chapter-end card through the real scene (presentation/ui/chapter_end_card.tscn, wired 2026-11-29 on the owner's "Approve, wire
## it"): in Rootcrown the Colossus is woken and felled by a real swing; the card stays hidden until CHAPTER_END_DELAY ticks after the
## fall, then fades in over the running world with its text from data/dialogue/chapter1_end.json, ignores keys while it fades, moves
## its mark, closes on KEEP EXPLORING, and leaves for the title on RETURN TO TITLE. Another encounter's clear and leaving the scene
## bring no card. No save is read or written (no persist meta). Prints FAIL and exits 1 on failure.
const Explore := preload("res://presentation/explore/explore_scene.gd")
const InputFrame := preload("res://core/input_frame.gd")
const GameEvent := preload("res://core/game_event.gd")
const Card := preload("res://presentation/ui/chapter_end_card.gd")
const HOME: Vector2 = Vector2(512, 378)
var failures: int = 0
var scene: Explore
var changed_to: Array[String] = []


func _init() -> void:
	call_deferred("run")


func check(ok: bool, label: String) -> void:
	if not ok:
		printerr("CHAPTER END FAIL: ", label)
		failures += 1


func boss() -> Object:
	return scene.core.mobs.encounters[0].mobs[0]


func step(frame: InputFrame = null) -> void:
	scene.core.player.hp = scene.core.hero_max_hp()
	scene.advance(frame if frame != null else InputFrame.new())
	scene.fade_phase = &""


func steps(count: int) -> void:
	for i: int in count:
		step()


func finish() -> void:
	scene.queue_free()
	await process_frame
	if failures == 0:
		print("CHAPTER END OK")
	quit(1 if failures else 0)


func run() -> void:
	if Engine.has_meta(Explore.PERSIST_META):
		Engine.remove_meta(Explore.PERSIST_META)
	Engine.set_meta(Explore.START_META, {"scene": &"rootcrown_layered"})
	scene = (load("res://presentation/explore/explore_scene.tscn") as PackedScene).instantiate() as Explore
	scene.change_scene = func(path: String) -> void: changed_to.append(path)
	root.add_child(scene)
	await process_frame
	scene.set_physics_process(false)
	scene.fade_phase = &""
	var card: Card = scene.chapter_end
	var text: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/dialogue/chapter1_end.json"))
	check(card != null and not card.visible, "the card is in the HUD, hidden")
	check((card.get_node("Title") as Label).text == String(text["title"]), "its title comes from the data file")
	check((card.get_node("Line1") as Label).text == String(text["lines"][0]), "its lines come from the data file")
	# another encounter's clear brings no card
	scene._on_event(GameEvent.new(GameEvent.ENCOUNTER_CLEARED, scene.snapshot.tick, {"encounter_id": &"stag_glade"}))
	steps(Explore.CHAPTER_END_DELAY + 5)
	check(not card.visible and scene.chapter_end_ticks == -1, "another clearing brings no card")
	# wake the Colossus and fell it with a real swing
	var flags: Array[StringName] = [&"received_first_sword", &"debug_all_unlocked"]
	scene.core.set_story_flags(flags)
	scene.core.player.position = HOME + Vector2(-70, 60)
	for i: int in 400:
		step()
		if boss().state == &"chase" and boss().state_ticks > 10:
			break
	boss().clear_telegraph()
	boss().position = HOME
	boss().hp = 1
	boss().cooldown = 100000
	for i: int in 90:
		if not boss().is_alive():
			break
		var swing: InputFrame = InputFrame.new()
		swing.attack_pressed = true
		scene.core.player.position = boss().position + Vector2(-60, 10)
		swing.aim = Vector2.RIGHT
		step(swing)
	check(not boss().is_alive() and scene.core.has_flag(&"cleared_rootcrown"), "the Colossus falls and Rootcrown is cleared")
	if boss().is_alive():
		await finish()
		return
	check(scene.chapter_end_ticks >= 0 and not card.visible, "the card is coming but not shown at the fall")
	steps(Explore.CHAPTER_END_DELAY - 1 - scene.chapter_end_ticks)
	check(not card.visible, "still hidden one tick before the delay")
	var tick: int = scene.snapshot.tick
	step()
	check(card.visible and card.modulate.a == 0.0, "it opens at the delay, transparent")
	check(scene.snapshot.tick == tick + 1, "the world keeps running under it")
	check(not scene.chapter_end_input(1, true, false) and card.choice == 0 and card.visible, "keys are ignored while it fades in")
	steps(Explore.CHAPTER_END_FADE / 2)
	check(card.modulate.a > 0.3 and card.modulate.a < 0.7, "it fades in: %.2f" % card.modulate.a)
	steps(Explore.CHAPTER_END_FADE)
	check(card.modulate.a == 1.0, "fully shown")
	check((card.get_node("Choice0") as Label).text.begins_with(Card.MARK), "KEEP EXPLORING is marked first")
	scene.chapter_end_input(1, false, false)
	check(card.choice == 1 and (card.get_node("Choice1") as Label).text.begins_with(Card.MARK), "S marks RETURN TO TITLE")
	scene.chapter_end_input(1, false, false)
	check(card.choice == 0, "the mark wraps round")
	check(not scene.chapter_end_input(0, true, false), "KEEP EXPLORING does not leave")
	check(not card.visible and scene.chapter_end_ticks == -1 and changed_to.is_empty(), "KEEP EXPLORING closes the card")
	steps(Explore.CHAPTER_END_DELAY + Explore.CHAPTER_END_FADE + 5)
	check(not card.visible, "it does not come back on its own")
	# open it again (as after another fall) and leave for the title
	scene.chapter_end_ticks = 0
	steps(Explore.CHAPTER_END_DELAY + Explore.CHAPTER_END_FADE)
	check(card.visible, "it opens again after a fall")
	check(not scene.chapter_end_input(0, false, true) and not card.visible, "Esc keeps exploring too")
	scene.chapter_end_ticks = 0
	steps(Explore.CHAPTER_END_DELAY + Explore.CHAPTER_END_FADE)
	scene.chapter_end_input(1, false, false)
	check(scene.chapter_end_input(0, true, false), "RETURN TO TITLE leaves")
	check(changed_to == [Explore.TITLE_SCENE], "the title is loaded: %s" % str(changed_to))
	check(scene.profile.story_flags.has(&"cleared_rootcrown") and scene.profile.scene_id == &"rootcrown_layered", "progress is recorded before leaving")
	# leaving the scene drops a coming card
	scene.chapter_end_ticks = 5
	scene.enter_scene(&"glade_layered", &"rootcrown_side")
	steps(Explore.CHAPTER_END_DELAY + 5)
	check(not card.visible and scene.chapter_end_ticks == -1, "leaving the scene drops the card")
	await finish()
