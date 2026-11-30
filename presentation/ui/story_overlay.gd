@tool
extends Control
## The road's story moments on screen (story_overlay.tscn; step 6a, docs/PLAN_colossus_step6.md): the narration caption (a strip near
## the top, under the objective and the boss panel, so it never covers the hero or the warnings at his feet) and the big name card
## (in the middle while a boss rises; it cannot attack then). It holds no rules and no text of its own: `sync` takes the snapshot's
## `story_caption` and `story_card` (core/explore_core.gd, words from data/dialogue/chapter1_story.json) and the tick, and fades them
## in and out by their start and end tick. In the editor it shows sample text so its layout can be edited.
const CAPTION_FADE_IN: int = 12
const CAPTION_FADE_OUT: int = 18
const CARD_FADE_IN: int = 20
const CARD_FADE_OUT: int = 30

@onready var caption: Control = $Caption
@onready var caption_text: Label = $Caption/Text
@onready var card: Control = $Card
@onready var card_title: Label = $Card/Title
@onready var card_subtitle: Label = $Card/Subtitle


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	if not Engine.is_editor_hint():
		caption.visible = false
		card.visible = false


## Shows `caption_view` and `card_view` ({} = none: {kind, title, lines, start_tick, end_tick}) as they are at `tick`.
func sync(caption_view: Dictionary, card_view: Dictionary, tick: int) -> void:
	caption.visible = not caption_view.is_empty()
	if caption.visible:
		caption_text.text = " ".join(PackedStringArray(caption_view.get("lines", [])))
		caption.modulate.a = alpha(caption_view, tick, CAPTION_FADE_IN, CAPTION_FADE_OUT)
	card.visible = not card_view.is_empty()
	if card.visible:
		card_title.text = str(card_view.get("title", ""))
		card_subtitle.text = " ".join(PackedStringArray(card_view.get("lines", [])))
		card.modulate.a = alpha(card_view, tick, CARD_FADE_IN, CARD_FADE_OUT)


## 0..1: rising over `fade_in` ticks from the start tick, falling over `fade_out` ticks to the end tick.
static func alpha(view: Dictionary, tick: int, fade_in: int, fade_out: int) -> float:
	var since: int = tick - int(view.get("start_tick", tick))
	var left: int = int(view.get("end_tick", tick)) - tick
	return clampf(minf(float(since + 1) / fade_in, float(left + 1) / fade_out), 0.0, 1.0)
