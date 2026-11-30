extends SceneTree
## The story moments through the real scene (step 6a, presentation/ui/story_overlay.tscn wired 2026-11-30 on the owner's "Yes, wire
## them"): in Rootcrown the climb caption shows on the first step with the data file's words and fades in; it leaves when its time
## is up; the Colossus's wake brings the name card with its title; a real swing fells it and the fall caption waits for the LEVEL UP
## banner, then shows; the chapter-end card comes after it and hides the overlay; the TAB menu hides it too. No save is read or
## written (no persist meta). Prints FAIL and exits 1 on failure.
const Explore := preload("res://presentation/explore/explore_scene.gd")
const InputFrame := preload("res://core/input_frame.gd")
const StoryBook := preload("res://core/story_book.gd")
const Overlay := preload("res://presentation/ui/story_overlay.gd")
const HOME: Vector2 = Vector2(512, 378)
var failures: int = 0
var scene: Explore


func _init() -> void:
	call_deferred("run")


func check(ok: bool, label: String) -> void:
	if not ok:
		printerr("STORY FAIL: ", label)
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


func line(id: StringName) -> String:
	return str(StoryBook.moment(StoryBook.default_book(), id)["lines"][0])


func finish() -> void:
	scene.queue_free()
	await process_frame
	if failures == 0:
		print("STORY OK")
	quit(1 if failures else 0)


func run() -> void:
	if Engine.has_meta(Explore.PERSIST_META):
		Engine.remove_meta(Explore.PERSIST_META)
	Engine.set_meta(Explore.START_META, {"scene": &"rootcrown_layered"})
	scene = (load("res://presentation/explore/explore_scene.tscn") as PackedScene).instantiate() as Explore
	scene.change_scene = func(_path: String) -> void: pass
	root.add_child(scene)
	await process_frame
	scene.set_physics_process(false)
	scene.fade_phase = &""
	var overlay: Overlay = scene.story_overlay
	var caption: Control = overlay.get_node("Caption")
	var card: Control = overlay.get_node("Card")
	var flags: Array[StringName] = [&"received_first_sword", &"debug_all_unlocked"]
	scene.core.set_story_flags(flags)
	check(overlay != null and overlay.get_parent() == scene.get_node("HUD"), "the overlay is in the HUD")
	check(not caption.visible and not card.visible, "nothing before the first step")
	# every line of the data file fits its place on one line (the strip and the card do not wrap)
	var book: Dictionary = StoryBook.default_book()
	for id: Variant in book["moments"]:
		var m: Dictionary = book["moments"][id]
		var label: Label = (caption.get_node("Text") if m["kind"] == "caption" else card.get_node("Subtitle")) as Label
		var words: String = " ".join(PackedStringArray(m["lines"]))
		var width: float = label.get_theme_font("font").get_string_size(words, HORIZONTAL_ALIGNMENT_LEFT, -1, label.get_theme_font_size("font_size")).x
		check(width <= label.size.x, "%s fits on one line: %.0f of %.0f px" % [id, width, label.size.x])
		if m["kind"] == "card":
			var title: Label = card.get_node("Title") as Label
			check(title.get_theme_font("font").get_string_size(str(m["title"]), HORIZONTAL_ALIGNMENT_LEFT, -1, title.get_theme_font_size("font_size")).x <= title.size.x, "%s title fits" % id)
	# the climb caption
	step()
	check(caption.visible and (caption.get_node("Text") as Label).text == line(&"rootcrown_climb"), "the climb caption, the data file's words")
	check(caption.modulate.a > 0.0 and caption.modulate.a < 0.5, "it fades in: %.2f" % caption.modulate.a)
	steps(Overlay.CAPTION_FADE_IN)
	check(caption.modulate.a == 1.0, "then fully shown")
	# the TAB menu hides it
	scene.character_menu.is_open = true
	scene._update_hud()
	check(not overlay.visible, "hidden under the menu")
	scene.character_menu.is_open = false
	scene._update_hud()
	check(overlay.visible, "back after the menu")
	var shown: Dictionary = scene.snapshot.story_caption
	steps(int(shown["end_tick"]) - scene.snapshot.tick + 1)
	check(not caption.visible, "gone when its time is up")
	# the name card as it wakes
	scene.core.player.position = HOME + Vector2(0, 170)
	for i: int in 30:
		step()
		if card.visible:
			break
	check(card.visible and (card.get_node("Title") as Label).text == "MOSSBOUND COLOSSUS", "the name card as it wakes")
	check((card.get_node("Subtitle") as Label).text == line(&"colossus_name"), "its subtitle from the data file")
	for i: int in 400:
		step()
		if boss().state == &"chase" and boss().state_ticks > 10:
			break
	check(not card.visible, "the card has gone once it has risen")
	# the fall: a real swing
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
	check(not boss().is_alive(), "the Colossus falls")
	if boss().is_alive():
		await finish()
		return
	var fall: int = scene.chapter_end_ticks
	steps(60 - fall)
	check(not caption.visible, "no fall caption under the LEVEL UP banner")
	steps(30)
	check(caption.visible and (caption.get_node("Text") as Label).text == line(&"colossus_fall"), "the fall caption after the banner")
	check(not scene.chapter_end.visible, "the chapter-end card waits for it")
	steps(Explore.CHAPTER_END_DELAY - scene.chapter_end_ticks + 2)
	check(scene.chapter_end.visible and not overlay.visible, "the chapter-end card comes after, and hides the overlay")
	await finish()
