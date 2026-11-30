@tool
extends Control
## The "Chapter 1 complete" card (chapter_end_card.tscn), shown over Rootcrown after the Mossbound Colossus falls, until the real
## ending exists (the owner's "Approve, wire it", 2026-11-29). presentation/explore/explore_scene.gd opens it CHAPTER_END_DELAY (240) ticks after the fall.
## Its text comes only from data/dialogue/chapter1_end.json (the owner rewrites it). It holds no rules: the scene that opens it
## decides what a confirmed choice does (keep exploring, or back to the title). In the editor it is shown with the first choice.
const TEXT_PATH: String = "res://data/dialogue/chapter1_end.json"
const MARK: String = "> "
const CHOSEN: Color = Color(0.9569, 0.9255, 0.8392, 1)
const OTHER: Color = Color(0.5, 0.56, 0.55, 1)

var choice: int = 0
var text: Dictionary = {}


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	text = load_text()
	_fill()
	if not Engine.is_editor_hint():
		visible = false


## The card's lines from TEXT_PATH; empty (and a warning) when the file is missing or broken.
static func load_text() -> Dictionary:
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(TEXT_PATH))
	if parsed is Dictionary:
		return parsed
	push_warning("chapter_end_card: no text in %s" % TEXT_PATH)
	return {}


## Opens or closes the card, the first choice marked.
func show_card(open: bool) -> void:
	visible = open
	choice = 0
	_fill()


## Moves the mark by `step` (wraps round the two choices).
func move(step: int) -> void:
	var count: int = maxi(1, (text.get("choices", []) as Array).size())
	choice = posmod(choice + step, count)
	_fill()


func _fill() -> void:
	_put_text("Title", String(text.get("title", "")))
	_put_text("Subtitle", String(text.get("subtitle", "")))
	var lines: Array = text.get("lines", [])
	for i: int in 2:
		_put_text("Line%d" % (i + 1), String(lines[i]) if i < lines.size() else "")
	var choices: Array = text.get("choices", [])
	for i: int in 2:
		var label: Label = get_node_or_null("Choice%d" % i) as Label
		if label == null:
			continue
		var words: String = String(choices[i]) if i < choices.size() else ""
		label.text = (MARK + words) if i == choice else words
		label.add_theme_color_override("font_color", CHOSEN if i == choice else OTHER)
	_put_text("Hint", String(text.get("hint", "")))


func _put_text(node: String, value: String) -> void:
	var label: Label = get_node_or_null(node) as Label
	if label != null:
		label.text = value
