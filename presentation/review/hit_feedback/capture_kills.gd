extends SceneTree
## Pictures for the owner (part 3 of docs/PLAN_hit_feedback.md, kills that react to the killing blow): the REAL forest fight of
## capture_hits.gd (Totoy with the katana, real inputs, the same every run) with the kill reactions (presentation/explore/
## kill_effects.gd). They were PROPOSED when the kills_* GIFs were made (plugged in by this script, the old death puff and ring held
## back); since the owner's "Wire, no hit-stop" (2026-11-29) they are the game's own and this records the game as it is (`--out=`
## names the folder; --hitstop and --kind= stay review-only options).
##   (no flag)          the katana's own reaction: slice
##   -- --hitstop       the same with a hit-stop: the whole game holds HITSTOP frames on each kill
##   -- --kind=ash      every kill forced to ash (how a lightning, Disintegration or Spirit Lantern kill looks)
##   -- --kind=shatter  every kill forced to shatter (how a blunt kill, the Stone Ward's, looks)
##   -- --weapon=star_staff  the same fight with the Star Staff: its own reaction, stars (not forced)
##   & "C:\Tools\Godot\Godot_v4.7.2-stable_win64_console.exe" --path . --resolution 1152x648 --script res://presentation/review/hit_feedback/capture_kills.gd
## Writes user://hit_feedback/kills_<variant>/seq_NNNN.png (every 2 ticks; hit-stop frames repeated) and meta.json (where each kill
## happens, in view pixels); tools/art/make_kill_gif.py makes the GIFs. No save is read or written.
const Explore := preload("res://presentation/explore/explore_scene.gd")
const InputFrame := preload("res://core/input_frame.gd")
const GameEvent := preload("res://core/game_event.gd")
const KillEffects := preload("res://presentation/explore/kill_effects.gd")
const OUT: String = "user://hit_feedback/"
const TICKS: int = 760  # long enough to reach the Ashback Boars after the Mosslings
const HITSTOP: int = 4  # frames held on a kill (about 67 ms at 60 frames a second)

var scene: Explore
var kills: KillEffects


func _init() -> void:
	call_deferred("run")


func shot(path: String) -> void:
	scene.queue_redraw()
	scene.hud.queue_redraw()
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png(OUT + path)


func nearest() -> Dictionary:
	var best: Dictionary = {}
	for mob: Dictionary in scene.snapshot.mobs:
		if mob["state"] == &"dead" or mob["type"] == &"colossus":
			continue
		if best.is_empty() or Vector2(mob["position"]).distance_to(scene.core.player.position) < Vector2(best["position"]).distance_to(scene.core.player.position):
			best = mob
	return best


func run() -> void:
	if DisplayServer.get_name() == "headless":
		print("capture_kills: run it windowed")
		quit(1)
		return
	var args: PackedStringArray = OS.get_cmdline_user_args()
	var hitstop: bool = args.has("--hitstop")
	var forced: String = ""
	var weapon: String = ""
	for a: String in args:
		if a.begins_with("--kind="):
			forced = a.trim_prefix("--kind=")
		if a.begins_with("--weapon="):
			weapon = a.trim_prefix("--weapon=")
	var folder: String = "kills_" + (forced if forced != "" else ("staff" if weapon == "star_staff" else "slice")) + ("_hitstop" if hitstop else "")
	for a: String in args:
		if a.begins_with("--out="):
			folder = a.trim_prefix("--out=")
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT + folder))
	if Engine.has_meta(Explore.PERSIST_META):
		Engine.remove_meta(Explore.PERSIST_META)
	Engine.set_meta(Explore.START_META, {"scene": &"forest_layered"})
	scene = (load("res://presentation/explore/explore_scene.tscn") as PackedScene).instantiate() as Explore
	root.add_child(scene)
	await process_frame
	scene.set_physics_process(false)
	scene.fade_phase = &""
	var flags: Array[StringName] = [&"received_first_sword", &"debug_all_unlocked"]
	scene.core.set_story_flags(flags)
	if weapon != "":
		scene.core.player.weapon_id = StringName(weapon)
	kills = scene.kill_effects
	kills.force_kind = StringName(forced)
	var first: Dictionary = {}
	for mob: Dictionary in scene.snapshot.mobs:
		if mob["type"] == &"mossling" and first.is_empty():
			first = mob
	scene.core.player.position = Vector2(first["position"]) + Vector2(-60, 30)
	var n: int = 0
	var marks: Array = []
	for i: int in TICKS:
		var frame: InputFrame = InputFrame.new()
		var mob: Dictionary = nearest()
		if not mob.is_empty():
			var to: Vector2 = Vector2(mob["position"]) - scene.core.player.position
			frame.aim = to.normalized()
			if to.length() > 24.0:
				frame.move = to.normalized()
			elif i % 9 == 0:
				frame.attack_pressed = true
		scene.core.player.hp = scene.core.hero_max_hp()
		scene.advance(frame)
		scene.fade_phase = &""
		scene.toast_ticks = 0
		var felled: bool = false
		for event: GameEvent in scene.core.last_events:
			if event.type == GameEvent.MOB_DEFEATED:
				felled = true
				var at: Vector2 = Vector2(event.data.get("position", Vector2.ZERO)) - scene.view_origin
				marks.append({"picture": n, "x": at.x, "y": at.y})
		if hitstop and felled:  # the whole game holds: the same picture again, no tick passes
			for h: int in HITSTOP:
				await shot("%s/seq_%04d.png" % [folder, n])
				n += 1
		if i % 2 == 0 or felled:
			await shot("%s/seq_%04d.png" % [folder, n])
			n += 1
	var meta: FileAccess = FileAccess.open(OUT + folder + "/meta.json", FileAccess.WRITE)
	meta.store_string(JSON.stringify({"kills": marks, "pictures": n, "hitstop": hitstop, "kind": forced if forced != "" else "own", "weapon": String(scene.core.player.weapon_id)}))
	meta.close()
	print("CAPTURE KILLS OK ", folder, " ", n, " pictures, ", marks.size(), " kills")
	quit(0)
