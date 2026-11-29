extends Node2D
## Kills that react to the blow that felled them (the owner's TikTok reference, 2026-11-28; docs/PLAN_hit_feedback.md, part 3). On a
## mob's fall its body flashes white, then:
##   slice   (a blade: the katana, daggers, scythe, Gale Cut, Moon Cleave, Phantom Cut, Breaking Edge): cut in two along a slant, the top
##           half sliding off away from Totoy and falling, a bright streak along the cut;
##   ash     (lightning, the Spirit Lantern): charred dark with blue embers, then crumbling to ash from the top down;
##   stars   (the Star Staff's blows and its Disintegration): glowing pale, then bursting into twinkling star motes that scatter;
##   shatter (anything else, a blunt blow): broken into chunks flung out that fall and bounce.
## Every kill also throws a few bits of sap, leaf and dirt and asks for a short shake. The pieces blink out at the end (no soft fade:
## hard alpha). Its replacing the mob's own death animation is presentation only: the core decided the kill (attack_hit carries what
## landed it). Bosses (the Stag, the Warden, the Colossus) keep their own deaths. Draws in the world, lit like the mobs.
const ExploreCore := preload("res://core/explore_core.gd")
const GameEvent := preload("res://core/game_event.gd")
const MobView := preload("res://presentation/explore/mob_view.gd")
const WHITE := preload("res://art/build/sprites_white.png")

const BLADES: Array[StringName] = [&"black_katana", &"dual_dagger", &"chain_scythe"]
const BLADE_SKILLS: Array[StringName] = [&"gale_cut", &"moon_cleave", &"phantom_cut", &"breaking_edge"]
const BURN_SKILLS: Array[StringName] = [&"spirit_lantern"]
const STAR_SKILLS: Array[StringName] = [&"disintegration"]
const STAFFS: Array[StringName] = [&"star_staff"]
const BOSSES: Array[StringName] = [&"stag", &"warden", &"colossus"]
const FLASH: int = 3  # ticks the body flashes white before it breaks
const LIFE: int = 60
const BLINK: int = 14  # its last ticks the pieces blink out
const SHAKE: int = 3
const DEBRIS: int = 10
const DEBRIS_COLOURS: Array[String] = ["4", "5", "3", "a", "b", "6"]  # leaf, sap and dirt: never red (the dodge cue)

var view: ExploreCore.ExploreSnapshot
var colors: Dictionary = {}
var frames: Dictionary = {}
var sprites: Texture2D
## Review only: show every kill as this reaction (to preview the looks on one weapon). Empty in the game.
var force_kind: StringName = &""
## {id, kind, tick, frame, left, at, side, base (its random seed)}
var kills: Array[Dictionary] = []
var _last: Dictionary = {}  # mob id -> {frame, left, at}: how it looked on its last living tick
var _blows: Dictionary = {}  # mob id -> the data of the last hero hit on it
var _shake: int = 0
var _atlas: Image = null
var _pixels: Dictionary = {}  # "frame|left" -> [[x, y, colour], ...] its opaque pixels


func _ready() -> void:
	use_parent_material = true  # the scene's light (night, lamps) falls on the pieces as on the mobs
	z_index = 5


func clear() -> void:
	kills.clear()
	_last.clear()
	_blows.clear()
	_shake = 0


## A shake the scene should play now (taken once).
func take_shake() -> int:
	var out: int = _shake
	_shake = 0
	return out


func sync(value: ExploreCore.ExploreSnapshot, palette: Dictionary, frame_table: Dictionary, atlas: Texture2D) -> void:
	view = value
	colors = palette
	frames = frame_table
	sprites = atlas
	for mob: Dictionary in value.mobs:
		if mob["state"] != &"dead" and not BOSSES.has(mob["type"]):
			_last[int(mob["id"])] = {"frame": MobView.frame(mob, value.telegraphs, value.tick), "left": Vector2(mob["facing"]).x < 0.0, "at": mob["position"]}
	kills = kills.filter(func(k: Dictionary) -> bool: return value.tick - int(k["tick"]) < LIFE)
	queue_redraw()


func handle_event(event: GameEvent, state: ExploreCore.ExploreSnapshot) -> void:
	match event.type:
		GameEvent.ATTACK_HIT:
			if int(event.data.get("attacker_id", -1)) == state.hero.id:
				_blows[int(event.data.get("target_id", -1))] = event.data
		GameEvent.MOB_DEFEATED:
			var id: int = int(event.data.get("mob_id", -1))
			if BOSSES.has(event.data.get("type", &"")) or not _last.has(id):
				return
			var look: Dictionary = _last[id]
			var at: Vector2 = event.data.get("position", look["at"])
			var kind: StringName = force_kind if force_kind != &"" else kind_of(_blows.get(id, {}))
			kills.append({"id": id, "kind": kind, "tick": event.tick, "frame": look["frame"], "left": look["left"], "at": at,
				"side": 1.0 if at.x >= state.hero.position.x else -1.0, "base": id * 7919 + event.tick})
			_blows.erase(id)
			_last.erase(id)
			_shake = maxi(_shake, SHAKE)


## While its reaction plays the scene leaves the mob (and its death animation) undrawn.
func hides(id: int) -> bool:
	for k: Dictionary in kills:
		if int(k["id"]) == id:
			return true
	return false


## What the killing blow was, from its attack_hit data.
static func kind_of(blow: Dictionary) -> StringName:
	var skill: StringName = StringName(blow.get("skill_id", &""))
	if bool(blow.get("lightning_strike", false)) or BURN_SKILLS.has(skill):
		return &"ash"
	if STAR_SKILLS.has(skill) or STAFFS.has(StringName(blow.get("weapon_id", &""))):
		return &"stars"
	if blow.has("barrage_slash") or blow.has("reaper_coil_hit") or BLADE_SKILLS.has(skill) or BLADES.has(StringName(blow.get("weapon_id", &""))):
		return &"slice"
	return &"shatter"


func _draw() -> void:
	if view == null or sprites == null:
		return
	for k: Dictionary in kills:
		var key: String = k["frame"]
		if not frames.has(key):
			continue
		var age: int = view.tick - int(k["tick"])
		var f: Dictionary = frames[key]
		var w: float = float(f["w"])
		var h: float = float(f["h"])
		var left: bool = bool(k["left"])
		var at: Vector2 = Vector2(k["at"]).round()
		var corner: Vector2 = at - Vector2(w - float(f["ax"]) if left else float(f["ax"]), float(f["ay"]))
		var src: Rect2 = Rect2(float(f["x"]), float(f["y"]), w, h)
		var shown: bool = age < LIFE - BLINK or posmod(age / 2, 2) == 0
		if age < FLASH:  # the white flash of the blow
			draw_texture_rect_region(WHITE, Rect2(corner, Vector2(-w if left else w, h)), src)
			continue
		var t: int = age - FLASH
		if shown:
			match StringName(k["kind"]):
				&"slice":
					_slice(k, t, corner, src, left, at)
				&"ash":
					_ash(k, t, corner, src, left, at)
				&"stars":
					_stars(k, t, corner, src, left)
				_:
					_shatter(k, t, corner, src, left, at)
		_debris(k, t, at, h, shown)


# ---- slice ------------------------------------------------------------------------------------------------------------------

func _slice(k: Dictionary, t: int, corner: Vector2, src: Rect2, left: bool, _at: Vector2) -> void:
	var w: float = src.size.x
	var h: float = src.size.y
	var side: float = float(k["side"])
	var along: Vector2 = Vector2(1.0, -0.38 * side).normalized()  # the cut rises away from Totoy
	var middle: Vector2 = corner + Vector2(w * 0.5, h * 0.55)
	var normal: Vector2 = Vector2(along.y, -along.x)
	if normal.y > 0.0:
		normal = -normal  # pointing up: the top half's side
	var rect: PackedVector2Array = PackedVector2Array([corner, corner + Vector2(w, 0), corner + Vector2(w, h), corner + Vector2(0, h)])
	var top: PackedVector2Array = _clip(rect, middle, normal)
	var bottom: PackedVector2Array = _clip(rect, middle, -normal)
	# the top half slides off along the cut, away from Totoy, then drops to the ground; the bottom slumps a little
	var slide: float = minf(float(t), 14.0) * 1.1
	var drop: float = maxf(0.0, float(t) - 6.0)
	var fall: Vector2 = along * side * slide + Vector2(0.0, minf(0.09 * drop * drop, h * 0.5))
	_piece(top, fall, corner, src, left)
	_piece(bottom, Vector2(-side * minf(float(t), 6.0) * 0.25, minf(float(t), 8.0) * 0.25), corner, src, left)
	if t < 4:  # the streak of the blade along the cut
		var reach: float = w * 0.5 + 6.0
		draw_line((middle - along * reach).round(), (middle + along * reach).round(), colors["p"] if t < 2 else colors["1"], 1.0)


## Keeps the part of `poly` on the side of the line through `point` that `normal` points to (Sutherland-Hodgman, one edge).
static func _clip(poly: PackedVector2Array, point: Vector2, normal: Vector2) -> PackedVector2Array:
	var out: PackedVector2Array = PackedVector2Array()
	for i: int in poly.size():
		var a: Vector2 = poly[i]
		var b: Vector2 = poly[(i + 1) % poly.size()]
		var da: float = (a - point).dot(normal)
		var db: float = (b - point).dot(normal)
		if da >= 0.0:
			out.append(a)
		if (da >= 0.0) != (db >= 0.0):
			out.append(a.lerp(b, da / (da - db)))
	return out


## One piece of the body (a polygon in its standing place) drawn moved by `offset`, textured from the atlas (mirrored as it stood).
func _piece(poly: PackedVector2Array, offset: Vector2, corner: Vector2, src: Rect2, left: bool) -> void:
	if poly.size() < 3:
		return
	var size: Vector2 = sprites.get_size()
	var points: PackedVector2Array = PackedVector2Array()
	var uvs: PackedVector2Array = PackedVector2Array()
	for p: Vector2 in poly:
		var local: Vector2 = p - corner
		var u: float = src.position.x + (src.size.x - local.x if left else local.x)
		uvs.append(Vector2(u / size.x, (src.position.y + local.y) / size.y))
		points.append((p + offset).round())
	draw_colored_polygon(points, Color.WHITE, uvs, sprites)


# ---- ash --------------------------------------------------------------------------------------------------------------------

func _ash(k: Dictionary, t: int, corner: Vector2, src: Rect2, left: bool, _at: Vector2) -> void:
	var pixels: Array = _opaque(String(k["frame"]), left, src)
	var h: float = src.size.y
	var charred: Color = colors["e"]
	var base: int = int(k["base"])
	for i: int in pixels.size():
		var p: Array = pixels[i]
		var local: Vector2 = Vector2(float(p[0]), float(p[1]))
		var r: int = (base + i * 2654435761) & 0x7fffffff
		var delay: float = 8.0 + local.y / h * 16.0 + float(r % 5)  # it crumbles from the top down
		var dt: float = float(t) - delay
		if dt < 0.0:  # still standing, charred, with the song's blue embers flickering in it
			var ember: bool = r % 23 == 0 and posmod(t + i, 6) < 3
			draw_rect(Rect2(corner + local, Vector2.ONE), colors["o"] if ember else (colors["0"] if r % 3 == 0 else charred))
			continue
		if dt > 16.0 + float(r % 14):
			continue
		var drift: Vector2 = Vector2(sin(float(r % 628) * 0.01 + dt * 0.25) * dt * 0.18, -dt * (0.35 + float(r % 7) * 0.05))
		draw_rect(Rect2((corner + local + drift).round(), Vector2.ONE), colors["g"] if r % 4 == 0 else (colors["f"] if r % 4 == 1 else colors["e"]))


## The frame's opaque pixels in its standing place (mirrored as it stood), read once from the atlas.
func _opaque(frame: String, left: bool, src: Rect2) -> Array:
	var key: String = "%s|%s" % [frame, left]
	if _pixels.has(key):
		return _pixels[key]
	var out: Array = []
	if _atlas == null:
		_atlas = sprites.get_image()
		if _atlas != null and _atlas.is_compressed():
			_atlas.decompress()
	if _atlas != null:
		for y: int in int(src.size.y):
			for x: int in int(src.size.x):
				if _atlas.get_pixel(int(src.position.x) + x, int(src.position.y) + y).a > 0.5:
					out.append([int(src.size.x) - 1 - x if left else x, y])
	_pixels[key] = out
	return out


# ---- stars ------------------------------------------------------------------------------------------------------------------

## Glowing pale, then every second pixel of the body flies out from its middle as a star mote, twinkling, and goes out.
func _stars(k: Dictionary, t: int, corner: Vector2, src: Rect2, left: bool) -> void:
	var pixels: Array = _opaque(String(k["frame"]), left, src)
	var middle: Vector2 = src.size * 0.5
	var base: int = int(k["base"])
	var glow: int = 5  # ticks it glows before it bursts
	for i: int in pixels.size():
		var p: Array = pixels[i]
		var local: Vector2 = Vector2(float(p[0]), float(p[1]))
		var r: int = (base + i * 2654435761) & 0x7fffffff
		if t < glow:  # the body lit from within: cream and the song's pale blue
			draw_rect(Rect2(corner + local, Vector2.ONE), colors["1"] if (int(local.x) + int(local.y) + t) % 3 == 0 else colors["o"])
			continue
		if (i + base) % 2 == 1:
			continue
		var dt: float = float(t - glow)
		var life: float = 14.0 + float(r % 16)
		if dt > life:
			continue
		var away: Vector2 = (local - middle).normalized() if local.distance_to(middle) > 0.5 else Vector2.UP
		var speed: float = 0.35 + float(r % 9) * 0.09
		var pos: Vector2 = corner + local + away * speed * dt * (1.0 - dt / (life * 2.2)) + Vector2(0.0, -0.18 * dt)
		var colour: Color = [colors["1"], colors["p"], colors["o"], colors["u"]][r % 4]
		if r % 7 == 0 and posmod(t + i, 4) < 2:  # a few twinkle as little crosses
			draw_rect(Rect2(pos.round() + Vector2(-1, 0), Vector2(3, 1)), colour)
			draw_rect(Rect2(pos.round() + Vector2(0, -1), Vector2(1, 3)), colour)
		else:
			draw_rect(Rect2(pos.round(), Vector2.ONE), colour)


# ---- shatter ----------------------------------------------------------------------------------------------------------------

func _shatter(k: Dictionary, t: int, corner: Vector2, src: Rect2, left: bool, at: Vector2) -> void:
	var cells: int = 3
	var cw: float = ceilf(src.size.x / cells)
	var ch: float = ceilf(src.size.y / cells)
	var base: int = int(k["base"])
	for gy: int in cells:
		for gx: int in cells:
			var r: int = (base + (gy * cells + gx) * 40503) & 0x7fffffff
			var local: Rect2 = Rect2(gx * cw, gy * ch, minf(cw, src.size.x - gx * cw), minf(ch, src.size.y - gy * ch))
			if local.size.x <= 0.0 or local.size.y <= 0.0:
				continue
			var out_x: float = (local.get_center().x - src.size.x * 0.5) / src.size.x
			var vx: float = out_x * 2.4 + float(r % 9 - 4) * 0.12
			var vy: float = -1.2 - float(r % 7) * 0.18 - float(cells - 1 - gy) * 0.3
			var pos: Vector2 = corner + local.position + Vector2(vx * t, vy * t + 0.11 * t * t)
			var floor_y: float = at.y - local.size.y + float(r % 3)
			if pos.y > floor_y:  # landed: it rests where it fell
				pos.y = floor_y
			var uv: Rect2 = Rect2(src.position.x + (src.size.x - local.position.x - local.size.x if left else local.position.x), src.position.y + local.position.y, local.size.x, local.size.y)
			draw_texture_rect_region(sprites, Rect2(pos.round(), Vector2(-local.size.x if left else local.size.x, local.size.y)), uv)


# ---- debris (every kill) ----------------------------------------------------------------------------------------------------

func _debris(k: Dictionary, t: int, at: Vector2, h: float, shown: bool) -> void:
	if not shown:
		return
	var base: int = int(k["base"])
	for i: int in DEBRIS:
		var r: int = (base + i * 69069) & 0x7fffffff
		var vx: float = float(r % 21 - 10) * 0.14
		var vy: float = -1.4 - float(r % 9) * 0.15
		var start: Vector2 = at + Vector2(0, -h * 0.45)
		var pos: Vector2 = start + Vector2(vx * t, vy * t + 0.12 * t * t)
		var ground: float = at.y + float(r % 5) - 2.0
		if pos.y > ground:
			pos = Vector2(start.x + vx * (t * 0.6), ground)
		var size: float = 2.0 if r % 4 == 0 else 1.0
		draw_rect(Rect2(pos.round(), Vector2(size, size)), colors[DEBRIS_COLOURS[r % DEBRIS_COLOURS.size()]])
