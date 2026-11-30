extends "res://tests/test_case.gd"
## The road's story moments (core/story_book.gd, data/dialogue/chapter1_story.json, the triggers in core/explore_core.gd; step 6a of
## docs/PLAN_colossus_step6.md): Rootcrown's climb and landing captions, the Colossus's name card on every wake, a caption at each phase
## change and at its fall. A `once` moment plays once per save (its flag story_<id>); captions wait for one another; the moments are in
## the snapshot with their start and end tick, and in a `story_moment` event. Other scenes play none.

const SceneDefs := preload("res://core/scene_defs.gd")
const ExploreCore := preload("res://core/explore_core.gd")
const StoryBook := preload("res://core/story_book.gd")
const Colossus := preload("res://core/colossus.gd")

const SCENE: StringName = SceneDefs.ROOTCROWN_LAYERED
const ARMED: Array[StringName] = [&"received_first_sword", &"debug_all_unlocked"]
const HOME: Vector2 = Vector2(512, 378)


func _core(flags: Array[StringName] = ARMED) -> ExploreCore:
	var core: ExploreCore = ExploreCore.new(SCENE)
	core.set_story_flags(flags)
	return core


func _boss(core: ExploreCore) -> Colossus:
	return core.mobs.encounters[0].mobs[0] as Colossus


func _steps(core: ExploreCore, ticks: int, frame: InputFrame = null) -> Array[GameEvent]:
	var seen: Array[GameEvent] = []
	for i: int in ticks:
		core.step(frame if frame != null else InputFrame.new())
		seen.append_array(core.last_events)
	return seen


func _moments(events: Array[GameEvent]) -> Array:
	return events.filter(func(e: GameEvent) -> bool: return e.type == GameEvent.STORY_MOMENT).map(func(e: GameEvent) -> StringName: return e.data["moment_id"])


## The fight on: the Colossus has risen, holds its attacks, and the hero stands where a left swing reaches it.
func _fight(core: ExploreCore) -> void:
	core.player.position = HOME + Vector2(0, 170)
	_steps(core, Tuning.COLOSSUS_WAKE_TICKS + 2)
	var boss: Colossus = _boss(core)
	boss.position = HOME
	boss.cooldown = 100000
	boss.clear_telegraph()


## One real swing of the hero from its right, and the 30 ticks after it.
func _swing(core: ExploreCore) -> Array[GameEvent]:
	core.player.position = _boss(core).position + Vector2(62, 0)
	var frame: InputFrame = input(Vector2.ZERO, false, false, true)
	frame.aim = Vector2.LEFT
	core.step(frame)
	var seen: Array[GameEvent] = core.last_events.duplicate()
	seen.append_array(_steps(core, 30))
	return seen


func test_the_data_is_valid_and_names_real_scenes() -> void:
	var book: Dictionary = StoryBook.default_book()
	assert_false(book.is_empty(), "the file loads")
	assert_eq(StoryBook.validate(book, SceneDefs.ALL), [] as Array[String], "valid")
	assert_eq(StoryBook.flags_in_scene(book, SCENE), [&"story_rootcrown_climb", &"story_rootcrown_landing", &"story_colossus_phase2",
		&"story_colossus_phase3", &"story_colossus_fall"] as Array[StringName], "the once moments of Rootcrown (the name card repeats)")


func test_validate_rejects_broken_moments() -> void:
	var bad: Dictionary = {"version": 1, "moments": {
		"no_trigger": {"scene": "rootcrown_layered", "on": {"event": "sunrise"}, "kind": "caption", "hold": 120, "lines": ["x"]},
		"card_without_title": {"scene": "rootcrown_layered", "on": {"event": "scene_entered"}, "kind": "card", "hold": 120, "lines": ["x"]},
		"phase_without_number": {"scene": "rootcrown_layered", "on": {"event": "boss_phase"}, "kind": "caption", "hold": 120, "lines": ["x"]},
		"long_line": {"scene": "rootcrown_layered", "on": {"event": "scene_entered"}, "kind": "caption", "hold": 120, "lines": ["x".repeat(111)]},
		"too_short": {"scene": "rootcrown_layered", "on": {"event": "scene_entered"}, "kind": "caption", "hold": 10, "lines": ["x"]},
		"nowhere": {"scene": "moon", "on": {"event": "scene_entered"}, "kind": "caption", "hold": 120, "lines": ["x"]},
	}}
	var errors: Array[String] = StoryBook.validate(bad, SceneDefs.ALL)
	for id: String in ["no_trigger", "card_without_title", "phase_without_number", "long_line", "too_short", "nowhere"]:
		assert_true(errors.any(func(e: String) -> bool: return e.begins_with(id)), "rejected: " + id)


func test_a_phase_from_json_matches_the_cores_number() -> void:
	var book: Dictionary = StoryBook.default_book()
	var flags: Array[StringName] = []
	assert_eq(StoryBook.matches(book, {"event": "boss_phase", "scene": String(SCENE), "phase": 2}, flags), [&"colossus_phase2"] as Array[StringName])
	assert_eq(StoryBook.matches(book, {"event": "boss_phase", "scene": "glade_layered", "phase": 2}, flags), [] as Array[StringName], "only in its scene")


func test_entering_rootcrown_plays_the_climb_caption_once() -> void:
	var core: ExploreCore = _core()
	core.step(InputFrame.new())
	assert_eq(_moments(core.last_events), [&"rootcrown_climb"], "on the first step")
	assert_true(core.has_flag(&"story_rootcrown_climb"), "recorded for the save")
	var caption: Dictionary = core.snapshot().story_caption
	assert_eq([caption["id"], caption["kind"], caption["start_tick"]], [&"rootcrown_climb", &"caption", core.tick])
	assert_eq((caption["lines"] as Array)[0], StoryBook.moment(core.story_book, &"rootcrown_climb")["lines"][0], "the data file's line")
	assert_true(core.snapshot().story_card.is_empty(), "no card")
	var hold: int = int(StoryBook.moment(core.story_book, &"rootcrown_climb")["hold"])
	_steps(core, hold - 1)
	assert_false(core.snapshot().story_caption.is_empty(), "still shown on its last tick")
	core.step(InputFrame.new())
	assert_true(core.snapshot().story_caption.is_empty(), "then gone")
	var again: ExploreCore = _core(core.story_flags)
	assert_eq(_moments(_steps(again, 5)), [], "not again in that save")


func test_the_landing_caption_waits_for_the_climb_caption() -> void:
	var core: ExploreCore = _core()
	var seen: Array[GameEvent] = _steps(core, 60, input(Vector2.UP))
	assert_eq(core.last_checkpoint, &"rootcrown_layered_stair", "he reached the landing")
	assert_eq(_moments(seen), [&"rootcrown_climb", &"rootcrown_landing"])
	var climb_end: int = core.snapshot().story_caption["end_tick"]
	var landing: GameEvent = seen.filter(func(e: GameEvent) -> bool: return e.type == GameEvent.STORY_MOMENT and e.data["moment_id"] == &"rootcrown_landing")[0]
	assert_eq(int(landing.data["start_tick"]), climb_end + ExploreCore.STORY_CAPTION_GAP, "after the first, with a gap")
	assert_eq(core.snapshot().story_caption["id"], &"rootcrown_climb", "the first still shows")
	_steps(core, climb_end + ExploreCore.STORY_CAPTION_GAP - core.tick)
	assert_eq(core.snapshot().story_caption["id"], &"rootcrown_landing", "then the landing's")


func test_the_name_card_shows_on_every_wake() -> void:
	var core: ExploreCore = _core()
	_steps(core, 2)
	core.player.position = HOME + Vector2(0, 170)
	core.step(InputFrame.new())
	assert_eq(_moments(core.last_events), [&"colossus_name"], "as it wakes")
	var card: Dictionary = core.snapshot().story_card
	assert_eq([card["kind"], card["title"], card["lines"]], [&"card", "MOSSBOUND COLOSSUS", ["GUARDIAN OF THE FOREST BEACON"]])
	assert_false(core.has_flag(&"story_colossus_name"), "a card that repeats records nothing")
	assert_eq(int(card["end_tick"]) - int(card["start_tick"]) + 1, int(StoryBook.moment(core.story_book, &"colossus_name")["hold"]))
	_boss(core).cooldown = 100000
	var events: Array[GameEvent] = []
	core.player.hp = 0
	core.player.die(core.tick, events)
	_steps(core, Tuning.HERO_DEFEAT_TICKS + 2)
	assert_eq(_boss(core).state, &"idle", "asleep again after the defeat")
	core.player.position = HOME + Vector2(0, 170)
	core.step(InputFrame.new())
	assert_eq(_moments(core.last_events), [&"colossus_name"], "and named again on the next wake")


func test_each_phase_change_and_the_fall_have_a_caption_once() -> void:
	var core: ExploreCore = _core()
	_fight(core)
	_steps(core, 400)  # the climb caption has gone
	_boss(core).hp = 361
	var seen: Array[GameEvent] = _swing(core)
	assert_eq(_boss(core).phase, 2, "a real swing crossed 60 %")
	assert_eq(_moments(seen), [&"colossus_phase2"])
	assert_eq(core.snapshot().story_caption.get("id", &""), &"colossus_phase2", "shown at once (nothing waits)")
	_boss(core).hp = 151
	_boss(core).clear_telegraph()
	_boss(core).cooldown = 100000
	seen = _swing(core)
	assert_eq([_boss(core).phase, _moments(seen)], [3, [&"colossus_phase3"]], "phase 3")
	for i: int in 1000:  # the phase captions have gone (they queued one behind the other; the fall's would wait behind them)
		if core._captions.is_empty():
			break
		core.step(InputFrame.new())
	assert_true(core._captions.is_empty(), "no caption left")
	_boss(core).hp = 1
	_boss(core).clear_telegraph()
	_boss(core).cooldown = 100000
	if _boss(core).state == Colossus.STATE_BROKEN:
		_boss(core).set_state(&"chase")
	seen = _swing(core)
	assert_false(_boss(core).is_alive(), "felled")
	assert_eq(_moments(seen), [&"colossus_fall"], "the fall")
	var fall: GameEvent = seen.filter(func(e: GameEvent) -> bool: return e.type == GameEvent.STORY_MOMENT)[0]
	assert_eq(int(fall.data["start_tick"]), fall.tick + int(StoryBook.moment(core.story_book, &"colossus_fall")["delay"]), "it waits for the LEVEL UP banner")
	for flag: StringName in [&"story_colossus_phase2", &"story_colossus_phase3", &"story_colossus_fall"]:
		assert_true(core.has_flag(flag), "recorded: " + String(flag))


func test_other_scenes_play_nothing() -> void:
	for scene: StringName in [SceneDefs.VILLAGE_LAYERED, SceneDefs.GLADE_LAYERED, SceneDefs.FOREST_LAYERED]:
		var core: ExploreCore = ExploreCore.new(scene)
		assert_eq(_moments(_steps(core, 5)), [], "nothing in " + String(scene))
		assert_true(core.snapshot().story_caption.is_empty() and core.snapshot().story_card.is_empty())
