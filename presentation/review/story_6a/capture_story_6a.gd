extends SceneTree
## Pictures for the owner, step 6a (docs/PLAN_colossus_step6.md): the REAL game in Rootcrown from the top of the stair, with the story
## moments the core now plays (data/dialogue/chapter1_story.json) drawn by presentation/ui/story_overlay.tscn (a mock this script added
## until the owner's "Yes, wire them" of 2026-11-30; since then the scene's own overlay, wired in explore_scene.gd). Totoy walks up the climb (the climb caption, then
## the landing's), wakes the Colossus (the name card), real swings take it into phase 2 and 3 (their captions, the boss free to attack
## so its warnings show) and fell it (the fall caption, after the LEVEL UP banner). The hero is kept alive.
##   & "C:\Tools\Godot\Godot_v4.7.2-stable_win64_console.exe" --path . --resolution 1152x648 --script res://presentation/review/story_6a/capture_story_6a.gd
## Writes user://story_6a/<name>.png; tools/art/make_story_6a_review.py makes the sheet. No save is read or written.
const Explore := preload("res://presentation/explore/explore_scene.gd")
const InputFrame := preload("res://core/input_frame.gd")
const Overlay := preload("res://presentation/ui/story_overlay.gd")
const OUT: String = "user://story_6a/"
const HOME: Vector2 = Vector2(512, 378)

var scene: Explore
var overlay: Overlay


func _init() -> void:
	call_deferred("run")


func boss() -> Object:
	return scene.core.mobs.encounters[0].mobs[0]


func step(frame: InputFrame = null) -> void:
	scene.core.player.hp = scene.core.hero_max_hp()
	scene.advance(frame if frame != null else InputFrame.new())
	scene.fade_phase = &""


func walk(direction: Vector2, ticks: int) -> void:
	var frame: InputFrame = InputFrame.new()
	frame.move = direction
	for i: int in ticks:
		step(frame)


func shot(name: String) -> void:
	scene.queue_redraw()
	scene.hud.queue_redraw()
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	var error: Error = root.get_texture().get_image().save_png(OUT + name + ".png")
	print("CAPTURE ", name, " ", error_string(error), " caption=", scene.snapshot.story_caption.get("id", ""), " card=", scene.snapshot.story_card.get("id", ""))


## Steps until the caption `id` is on screen and `after` ticks into it.
func until_caption(id: StringName, after: int, limit: int = 600) -> bool:
	for i: int in limit:
		var shown: Dictionary = scene.snapshot.story_caption
		if shown.get("id", &"") == id and scene.snapshot.tick - int(shown["start_tick"]) >= after:
			return true
		step()
	return false


## One real swing from the boss's right.
func swing() -> void:
	scene.core.player.position = boss().position + Vector2(62, 0)
	var frame: InputFrame = InputFrame.new()
	frame.attack_pressed = true
	frame.aim = Vector2.LEFT
	step(frame)


func run() -> void:
	if DisplayServer.get_name() == "headless":
		print("capture_story_6a: run it windowed")
		quit(1)
		return
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT))
	if Engine.has_meta(Explore.PERSIST_META):
		Engine.remove_meta(Explore.PERSIST_META)
	Engine.set_meta(Explore.START_META, {"scene": &"rootcrown_layered"})
	scene = (load("res://presentation/explore/explore_scene.tscn") as PackedScene).instantiate() as Explore
	root.add_child(scene)
	await process_frame
	scene.set_physics_process(false)
	scene.fade_phase = &""
	var flags: Array[StringName] = [&"received_first_sword", &"debug_all_unlocked"]
	scene.core.set_story_flags(flags)
	overlay = scene.story_overlay
	# the climb: its caption on arrival, the landing's after it
	walk(Vector2.UP, 30)
	await shot("s6a_01_climb")
	walk(Vector2.UP, 30)
	if not until_caption(&"rootcrown_landing", 30):
		print("FAIL capture_story_6a: no landing caption")
		quit(1)
		return
	await shot("s6a_02_landing")
	# up the hill until it wakes: the name card
	for i: int in 400:
		walk(Vector2.UP, 1)
		if not scene.snapshot.story_card.is_empty():
			break
	if scene.snapshot.story_card.is_empty():
		print("FAIL capture_story_6a: no name card")
		quit(1)
		return
	walk(Vector2.ZERO, 30)
	await shot("s6a_03_name_card")
	walk(Vector2.ZERO, 70)
	await shot("s6a_04_name_card_fading")
	for i: int in 200:
		step()
		if boss().state == &"chase":
			break
	# phase 2, then let it fight a little so its warnings show beside the caption
	boss().hp = 361
	boss().clear_telegraph()
	swing()
	if not until_caption(&"colossus_phase2", 5, 30):
		print("FAIL capture_story_6a: no phase 2 caption")
		quit(1)
		return
	scene.core.player.position = boss().position + Vector2(-90, 70)
	for i: int in 160:
		step()
		if not scene.snapshot.telegraphs.is_empty() and i > 40:
			break
	await shot("s6a_05_phase2")
	# phase 3
	boss().hp = 151
	boss().clear_telegraph()
	boss().cooldown = 100000
	walk(Vector2.ZERO, 300)
	if boss().state == &"posture_broken":
		boss().set_state(&"chase")
	swing()
	if not until_caption(&"colossus_phase3", 60, 120):
		print("FAIL capture_story_6a: no phase 3 caption")
		quit(1)
		return
	await shot("s6a_06_phase3")
	# the fall
	walk(Vector2.ZERO, 200)
	boss().hp = 1
	boss().clear_telegraph()
	boss().cooldown = 100000
	if boss().state == &"posture_broken":
		boss().set_state(&"chase")
	for i: int in 5:
		if boss().is_alive():
			swing()
			walk(Vector2.ZERO, 30)
	if not until_caption(&"colossus_fall", 20, 120):
		print("FAIL capture_story_6a: no fall caption")
		quit(1)
		return
	await shot("s6a_07_fall")
	print("CAPTURE STORY 6A OK")
	quit(0)
