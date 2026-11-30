extends SceneTree
## Pictures for the owner, step 4d (the story reaches Rootcrown): the REAL game in Rootcrown, the Colossus woken and felled by a
## real swing, Totoy walking up toward the lit beacon while "THE GUARDIAN FALLS" plays, then the chapter-end card
## (presentation/ui/chapter_end_card.tscn; a mock driven by this script until the owner's "Approve, wire it" of 2026-11-29, the
## scene's own card since) fading in, first with KEEP EXPLORING marked, then RETURN TO TITLE (moved with the scene's own keys
## handler, chapter_end_input). The hero is kept alive.
##   & "C:\Tools\Godot\Godot_v4.7.2-stable_win64_console.exe" --path . --resolution 1152x648 --script res://presentation/review/chapter_end/capture_chapter_end.gd
## Writes user://chapter_end/<name>.png and user://chapter_end/seq/seq_NNNN.png; tools/art/make_chapter_end_review.py makes the
## sheet and the GIF. No save is read or written.
const Explore := preload("res://presentation/explore/explore_scene.gd")
const InputFrame := preload("res://core/input_frame.gd")
const Card := preload("res://presentation/ui/chapter_end_card.gd")
const OUT: String = "user://chapter_end/"
const HOME: Vector2 = Vector2(512, 378)
const EVERY: int = 3  # ticks between the sequence's pictures
const WALK_TICKS: int = 150  # Totoy walks up toward the beacon after the fall
const CARD_AT: int = 240  # about when the scene's card starts to fade in (Explore.CHAPTER_END_DELAY; 160 until step 6a)
const FADE_TICKS: int = 24
const HOLD_TICKS: int = 75
const SECOND_TICKS: int = 45

var scene: Explore
var picture: int = 0


func _init() -> void:
	call_deferred("run")


func boss() -> Object:
	return scene.core.mobs.encounters[0].mobs[0]


func step(frame: InputFrame = null) -> void:
	scene.core.player.hp = scene.core.hero_max_hp()
	scene.advance(frame if frame != null else InputFrame.new())
	scene.fade_phase = &""


func shot(name: String) -> void:
	scene.queue_redraw()
	scene.hud.queue_redraw()
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	var error: Error = root.get_texture().get_image().save_png(OUT + name + ".png")
	if not name.begins_with("seq/"):
		print("CAPTURE ", name, " ", error_string(error))


func seq(tick: int) -> void:
	if tick % EVERY == 0:
		await shot("seq/seq_%04d" % picture)
		picture += 1


func run() -> void:
	if DisplayServer.get_name() == "headless":
		print("capture_chapter_end: run it windowed")
		quit(1)
		return
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT + "seq"))
	if Engine.has_meta(Explore.PERSIST_META):
		Engine.remove_meta(Explore.PERSIST_META)
	Engine.set_meta(Explore.START_META, {"scene": &"rootcrown_layered"})
	scene = (load("res://presentation/explore/explore_scene.tscn") as PackedScene).instantiate() as Explore
	root.add_child(scene)
	await process_frame
	scene.set_physics_process(false)
	scene.fade_phase = &""
	var card: Card = scene.chapter_end
	# wake it (armed and near) and let the appearing play out
	var flags: Array[StringName] = [&"received_first_sword", &"debug_all_unlocked"]
	scene.core.set_story_flags(flags)
	scene.core.player.position = HOME + Vector2(-70, 60)
	for i: int in 400:
		step()
		if boss().state == &"chase" and boss().state_ticks > 10:
			break
	# the last blow: a real swing from the left
	boss().clear_telegraph()
	boss().position = HOME
	boss().hp = 1
	boss().cooldown = 100000
	var tick: int = 0
	for i: int in 90:
		if not boss().is_alive():
			break
		var swing: InputFrame = InputFrame.new()
		swing.attack_pressed = true
		scene.core.player.position = boss().position + Vector2(-60, 10)
		swing.aim = Vector2.RIGHT
		step(swing)
		await seq(tick)
		tick += 1
	if boss().is_alive():
		print("FAIL capture_chapter_end: the Colossus did not fall")
		quit(1)
		return
	# after the fall: the death plays, the toast shows, Totoy walks up toward the lit beacon, then the card fades in
	var fell: int = tick
	var stills: Dictionary = {fell + 14: "ce_01_fall", fell + 48: "ce_02_guardian_falls", fell + WALK_TICKS: "ce_03_beacon_lit"}
	var end: int = fell + CARD_AT + FADE_TICKS + HOLD_TICKS + SECOND_TICKS
	while tick < end:
		var frame: InputFrame = InputFrame.new()
		if tick - fell > 30 and tick - fell < WALK_TICKS:
			frame.move = Vector2(0, -1)
		step(frame)
		var since: int = tick - fell
		if since == CARD_AT + FADE_TICKS + HOLD_TICKS:
			scene.chapter_end_input(1, false, false)
		if since == CARD_AT + FADE_TICKS + 40:
			await shot("ce_04_card")
		if since == end - fell - 10:
			await shot("ce_05_card_title")
		if stills.has(tick):
			await shot(stills[tick])
		await seq(tick)
		tick += 1
	var meta: Dictionary = {"every": EVERY, "pictures": picture, "fell_picture": fell / EVERY, "card_picture": (fell + CARD_AT) / EVERY}
	var file: FileAccess = FileAccess.open(OUT + "meta.json", FileAccess.WRITE)
	file.store_string(JSON.stringify(meta))
	file.close()
	print("CAPTURE CHAPTER END OK ", picture, " pictures, cleared ", scene.core.has_flag(&"cleared_rootcrown"), ", card shown ", card.visible, " choice ", card.choice)
	quit(0)
