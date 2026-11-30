extends RefCounted
## The road's story moments as data (data/dialogue/chapter1_story.json, docs/PLAN_colossus_step6.md): short narration captions and
## name cards that play when something happens in a scene (the hero enters it, reaches a checkpoint, a fight starts or ends, a boss
## changes phase). Pure data and checks; ExploreCore matches each step's events against it (`trigger_of`, `matches`) and puts what
## plays into its snapshot. Same idea as core/dialogue_book.gd: the writer edits the JSON, `validate` rejects broken data.
##   {"version": 1, "moments": {"<id>": {"scene", "on": {"event", ...}, "kind" (caption or card), "once", "hold" (ticks),
##     "delay" (ticks before it shows, optional), "title" (cards), "lines": [1-2 lines]}}}
## A `once` moment records itself as the story flag `story_<id>` (FLAG_PREFIX) when it plays, so it never plays again in that save.
const PATH: String = "res://data/dialogue/chapter1_story.json"
const FLAG_PREFIX: String = "story_"
const KIND_CAPTION: StringName = &"caption"
const KIND_CARD: StringName = &"card"
## What can start a moment, and the key each one also needs ("" = none).
const TRIGGERS: Dictionary = {
	"scene_entered": "", "checkpoint": "checkpoint", "encounter_started": "encounter", "encounter_cleared": "encounter",
	"boss_phase": "phase",
}
const MAX_LINES_PER_MOMENT: int = 2
const MAX_TEXT_LENGTH: int = 110  # a line, in characters (as a dialogue line)
const MAX_TITLE_LENGTH: int = 40
const MAX_LINES_TOTAL: int = 40
const MIN_HOLD: int = 60
const MAX_HOLD: int = 600
const MAX_DELAY: int = 300


static func default_book() -> Dictionary:
	return load_book(PATH)


static func load_book(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		return {}
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	return parsed if parsed is Dictionary else {}


## The moment `id` ({} when unknown).
static func moment(book: Dictionary, id: StringName) -> Dictionary:
	var all: Dictionary = book.get("moments", {})
	return all.get(String(id), {})


## The story flag a `once` moment sets when it plays (empty for a moment that repeats or is unknown).
static func flag_of(book: Dictionary, id: StringName) -> StringName:
	var m: Dictionary = moment(book, id)
	return StringName(FLAG_PREFIX + String(id)) if not m.is_empty() and bool(m.get("once", true)) else &""


## The ids of the moments that would play for `trigger` ({event, scene, checkpoint?, encounter?, phase?}), in the file's order,
## leaving out the `once` ones whose flag is already set.
static func matches(book: Dictionary, trigger: Dictionary, flags: Array[StringName]) -> Array[StringName]:
	var out: Array[StringName] = []
	var all: Dictionary = book.get("moments", {})
	for key: Variant in all:
		var m: Dictionary = all[key]
		if str(m.get("scene", "")) != str(trigger.get("scene", "")):
			continue
		var on: Dictionary = m.get("on", {})
		var event: String = str(on.get("event", ""))
		if event != str(trigger.get("event", "")):
			continue
		var need: String = str(TRIGGERS.get(event, ""))
		if need != "" and _key(on.get(need, "")) != _key(trigger.get(need, "")):
			continue
		var flag: StringName = flag_of(book, StringName(str(key)))
		if flag != &"" and flags.has(flag):
			continue
		out.append(StringName(str(key)))
	return out


## The flags of every `once` moment that plays in `scene` (debug key Y clears Rootcrown's so its moments play again).
static func flags_in_scene(book: Dictionary, scene: StringName) -> Array[StringName]:
	var out: Array[StringName] = []
	var all: Dictionary = book.get("moments", {})
	for key: Variant in all:
		var flag: StringName = flag_of(book, StringName(str(key)))
		if flag != &"" and str((all[key] as Dictionary).get("scene", "")) == String(scene):
			out.append(flag)
	return out


## Problems in the data (empty when fine).
static func validate(book: Dictionary, scenes: Array[StringName] = []) -> Array[String]:
	var errors: Array[String] = []
	if int(book.get("version", 0)) != 1:
		errors.append("version must be 1")
	var all: Variant = book.get("moments", null)
	if not (all is Dictionary) or (all as Dictionary).is_empty():
		errors.append("no moments")
		return errors
	var total: int = 0
	for key: Variant in all:
		var id: String = str(key)
		if not (all[key] is Dictionary):
			errors.append("%s: not an object" % id)
			continue
		var m: Dictionary = all[key]
		if (FLAG_PREFIX + id).length() > 40 or not _is_flag_text(id):
			errors.append("%s: an id must be a-z, 0-9 and _ and short enough for its flag (40 characters)" % id)
		var scene: String = str(m.get("scene", ""))
		if scene.is_empty() or (not scenes.is_empty() and not scenes.has(StringName(scene))):
			errors.append("%s: unknown scene '%s'" % [id, scene])
		var on: Variant = m.get("on", null)
		var event: String = str((on as Dictionary).get("event", "")) if on is Dictionary else ""
		if not TRIGGERS.has(event):
			errors.append("%s: 'on.event' must be one of %s" % [id, TRIGGERS.keys()])
		elif str(TRIGGERS[event]) != "" and not (on as Dictionary).has(str(TRIGGERS[event])):
			errors.append("%s: a %s moment needs on.%s" % [id, event, TRIGGERS[event]])
		var kind: StringName = StringName(str(m.get("kind", "")))
		if kind != KIND_CAPTION and kind != KIND_CARD:
			errors.append("%s: kind must be caption or card" % id)
		if kind == KIND_CARD and str(m.get("title", "")).strip_edges().is_empty():
			errors.append("%s: a card needs a title" % id)
		if str(m.get("title", "")).length() > MAX_TITLE_LENGTH:
			errors.append("%s: the title is longer than %d characters" % [id, MAX_TITLE_LENGTH])
		var hold: int = int(m.get("hold", 0))
		if hold < MIN_HOLD or hold > MAX_HOLD:
			errors.append("%s: hold %d must be %d-%d ticks" % [id, hold, MIN_HOLD, MAX_HOLD])
		var delay: int = int(m.get("delay", 0))
		if delay < 0 or delay > MAX_DELAY:
			errors.append("%s: delay %d must be 0-%d ticks" % [id, delay, MAX_DELAY])
		var lines: Variant = m.get("lines", null)
		if not (lines is Array) or (lines as Array).is_empty() or (lines as Array).size() > MAX_LINES_PER_MOMENT:
			errors.append("%s: needs 1-%d lines" % [id, MAX_LINES_PER_MOMENT])
			continue
		for line: Variant in lines:
			total += 1
			var text: String = str(line)
			if text.strip_edges().is_empty():
				errors.append("%s: an empty line" % id)
			elif text.length() > MAX_TEXT_LENGTH:
				errors.append("%s: a line is %d characters (limit %d)" % [id, text.length(), MAX_TEXT_LENGTH])
	if total > MAX_LINES_TOTAL:
		errors.append("%d lines in total (limit %d)" % [total, MAX_LINES_TOTAL])
	return errors


## A trigger value as text; JSON numbers arrive as floats (2.0), the core's as ints (2): both give "2".
static func _key(value: Variant) -> String:
	if (value is float or value is int) and float(value) == floorf(float(value)):
		return str(int(value))
	return str(value)


static func _is_flag_text(text: String) -> bool:
	if text.is_empty():
		return false
	for i: int in text.length():
		var c: String = text[i]
		if not ((c >= "a" and c <= "z") or (c >= "0" and c <= "9") or c == "_"):
			return false
	return true
