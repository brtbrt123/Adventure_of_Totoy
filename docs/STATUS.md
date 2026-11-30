## The chapter 1 lines rewritten (2026-11-30, Claude, on the owner's "rewrite the lines in chapter 1"; kept and committed bd6e6c00 on "Keep and commit")

Only the words changed, in `data/dialogue/chapter1.json` (the village: 57 lines, budget 60, longest 102 of 110 characters),
`chapter1_story.json` (Rootcrown's six moments) and `chapter1_end.json` (the card's two lines); every conversation id, flag, grant,
speaker and line count stays, and every control hint stays true (Tab for the menu, 1 for herbs, the post's four lessons, gold
parry / red dash). What changed: each speaker has a voice (Mira warm and practical, Tovan gruff, Edda calm, the Elder slow); the
lines that named the removed village gate are gone (Tovan: "Talk to Mira first"); the road's thread is seeded (the key "remembers"
that night, the Katana came back to the forge without him, the child's blue light "moved"); the beacon count stays as before (five
dark, the forest's barely glowing). Not touched: the intro cutscene (`data/cutscenes/intro.json`, its last beat still names the
rune gate) and the quest objectives (`data/quests/chapter1.json`, "Speak to Mira by the gate." left as the owner asked).
Checks: `smoke_story` now also measures every caption and card line against its label (one line, no wrap): passes; core tests 617
passed, 0 failed; STORY OK, CHAPTER END OK, VILLAGE TUTORIAL AND DIALOGUE OK (every dialogue line wraps to at most 3 rows). Before
and after, side by side: `presentation/review/chapter1_lines/before_after.md`.

## Step 6a wired: the story caption and name card in the game (2026-11-30, Claude; committed 75f53697)

The owner: "Yes, wire them". `presentation/explore/explore_scene.gd` adds `presentation/ui/story_overlay.tscn` to the HUD (under the
chapter-end card), calls `sync` with the snapshot's `story_caption` / `story_card` every step, and hides it while the TAB menu, a
conversation, the controls card or the chapter-end card is up. As proposed with the pictures, the fall caption no longer meets the
LEVEL UP banner (65 ticks): moments take an optional `delay` (`core/story_book.gd`, validated 0-300), the fall's is 70, so it shows
70 to 219 ticks after the fall; so the chapter-end card waits for it: `CHAPTER_END_DELAY` 160 -> 240. New `tests/smoke_story.gd`
(STORY OK: the climb caption with the data file's words and its fade, hidden under the menu, gone on time, the name card on the wake,
the fall caption after the banner, the chapter-end card after it hiding the overlay); `test_story` checks the fall's delay;
`smoke_chapter_end` passes with the new delay. The capture now records the scene's own overlay: `presentation/review/story_6a/`
(`story_6a_sheet.png` the wired game, `story_6a_mock_sheet.png` the approved mock; the name card and captions match it).
Committed and pushed on the owner's "Yes, commit" (`75f53697`); only my hunks of `docs/architecture.md` went in. Full harness (60 suites): its only flag was my own `test_story` (the test felled the boss while the phase captions were still queued,
so the fall's caption rightly waited behind them; the test now lets them finish); core tests rerun: 617 passed, 0 failed. Known: one
blow that skips from phase 1 to 3 plays only the phase 3 caption (the core emits one phase change).

## Step 6a: story moments in Rootcrown, core built, the look proposed (2026-11-30, Claude; committed 75f53697; wired, see above)

The owner approved the step 6 plan ([[PLAN_colossus_step6]]: Totoy silent, story lines once per save, the name card on every wake,
a fade home, Stone Ward, credits later) and said "Yes, build 6a".
**Core (built):** new `core/story_book.gd` (load, match, validate) and `data/dialogue/chapter1_story.json` (six DRAFT moments for the
owner to rewrite: the climb, the landing, the name card MOSSBOUND COLOSSUS / GUARDIAN OF THE FOREST BEACON, phase 2, phase 3, the
fall). `core/explore_core.gd` matches each step's events (`scene_entered` on a scene's first step, `checkpoint`, `encounter_started`,
`encounter_cleared`, `boss_phase_changed`), emits the new event `story_moment` (`core/game_event.gd`) and puts the moment in the
snapshot (`story_caption`, queued `STORY_CAPTION_GAP` 20 ticks apart; `story_card`). A `once` moment sets `story_<id>` (saved).
Debug key Y also clears Rootcrown's `story_*` flags (`presentation/explore/explore_scene.gd` `jump_to`). New `tests/core/test_story.gd`
(8 tests: data valid, broken data rejected, a JSON phase matches the core's, the climb caption once, the landing waits for it, the
card on every wake (also after a defeat), phase and fall captions through real swings, other scenes play none). Core tests: 617
passed, 0 failed. Notes: [[architecture]] (a "Story moments" item under the Colossus, my hunk only).
**Look (proposed, NOT wired):** `presentation/ui/story_overlay.tscn` / `.gd` (a caption strip at y 40-58 under the objective and boss
panel, Pixelify 8 on a dark band with teal rules; a name card band at y 70-114, Cinzel 16 title and 8 subtitle) fed only from the
snapshot. Real-game pictures with the overlay as a MOCK: `presentation/review/story_6a/` (`story_6a_sheet.png`, seven stills;
`capture_story_6a.gd`, sheet by `tools/art/make_story_6a_review.py`). Seen there: the fall caption overlaps the LEVEL UP banner that
pops at the kill (the owner decides: move the caption lower at the fall, or delay it). Wire on the owner's yes (add it to the HUD and
call `sync` in `advance`, a smoke).

## The assets backed up on Google Drive (2026-11-29, Claude in a side session; committed 682eafe4)

The owner asked to put all assets on Google Drive, organized. Done through the Claude Google Drive connector (Drive for desktop is not
installed): a private folder **Adventure of Totoy - assets** in the owner's My Drive (only the owner has access; no file in it is
shared) with 723 Drive files (105 zips, the rest loose) holding 14,842 project files, 622.5 MB, in 7 folders (sprites and tiles,
references and generator originals, UI, maps, audio, fonts, review pictures and GIFs) plus `_backup record`, and the Google Doc
**README - asset index** (each folder, the repo path it came from, licence and credit notes, what is missing, how to update). Audio
without a confirmed licence is marked so (the owner's ElevenLabs sounds, the YouTube "Electric SHOCK" file, the woodland sounds).
Never uploaded: `data/audio_candidates/`, `.godot/`, the owner's save, secrets; code and Godot `.import`/`.uid` files are left out.
**Not uploaded: 20 files over the connector's limit (about 7.3 MB a file), 205 MB;** 13 are review GIFs that are not in git (the kill
GIFs, `hit_feedback_before_after.gif`, five `colossus_5` GIFs, both `colossus_sweep` GIFs, `chapter_end.gif`), so this PC is their only
copy: the owner drags them into the matching Drive folder, or Drive for desktop, or a byte-split upload. Committed (`682eafe4`):
`tools/backup/drive_assets.py` (rebuilds the deterministic zips and lists what changed since the last upload) and [[ASSET_BACKUP]] (the
steps to update it). The upload record is `%LOCALAPPDATA%\TotoyDriveBackup\uploaded.json` (a copy in Drive `_backup record`).

## The story reaches Rootcrown (step 4d), and the chapter-end card (2026-11-29, Claude, committed 384d8e90)

Committed and pushed on the owner's "Commit" (`384d8e90`): the route, the card, the tests, the review pictures and the notes; only my
two sections of `docs/architecture.md` went in (the owner's hunks there stay uncommitted with the owner's other files). The GIF stays
out of git. PR #5 (the kill reactions) was merged by the owner on 2026-11-29 (merge `97dece0d`) before this commit, so 4d is on
`agent/codex/progression` only, not in `main` yet (a new PR when the owner wants one).

**Wired** on the owner's "Approve, wire it": `presentation/explore/explore_scene.gd` opens the card `CHAPTER_END_DELAY` (160) ticks
after the `rootcrown` encounter is cleared and fades it in over 24 ticks (keys ignored meanwhile) over the running world, the hero
idle. W/S (`menu_up`/`menu_down`) move the mark, E or Enter (`explore_interact`/`menu_accept`) confirm: KEEP EXPLORING (or Esc) closes
it, RETURN TO TITLE saves progress and loads the title. Leaving the scene drops a coming card; another encounter's clear brings none.
It decides nothing in the game (no core change). New `tests/smoke_chapter_end.gd` (CHAPTER END OK): the real fall, the delay, the
fade, the data-file text, the mark, both choices, Esc, other clears, leaving the scene. The wired card matches the approved mock
(`presentation/review/chapter_end/chapter_end_mock_vs_wired.png`; the few differing pixels are the world under the veil, which also
differs between two runs before the card shows). The capture script now records the scene's own card.
Full harness (59 suites, every one exit 0): its only flag was a script error in `test_chapter_route` (a walking test still aimed the
glade at the arena: fixed, and a missing exit is now a test failure instead of a script error); core tests rerun: 609 passed, 0 failed,
no script error.

Owner: "Route story to Rootcrown". The Stag Glade's root arch (exit renamed `to_arena` -> `to_rootcrown`, in
`data/scenes/glade_layered_props.json` and `presentation/maps/glade_layered.tscn`) leads to Rootcrown's `glade_side` once
`cleared_stag_glade` is set; no exit leads to the old arena any more (the title's BOSS FIGHT keeps it). A save made in the arena
(`ruins_gate`) now resumes at Rootcrown's `rootcrown_layered_stair` (`SceneDefs.LEGACY_SCENES` / `LEGACY_CHECKPOINTS`), so CONTINUE never
drops a story player into the old fight. Tests updated: `test_chapter_route`, `test_explore_core` (also: no exit leads to the arena),
`test_stag`, `test_glade_layered`, `smoke_explore_bot` (glade -> Rootcrown -> glade, no other scene loaded), `smoke_title` (CONTINUE from
an arena save opens Rootcrown, plus the walking test in `test_chapter_route`). Core tests 609 passed, 0 failed; Python tests 55 OK;
EXPLORE BOT SMOKE OK; TITLE SMOKE OK. Notes: the route comment in `core/scene_defs.gd`, `docs/architecture.md` (the route row and "The way in", my
hunks only), [[FINAL_SCENE_chapter1]].

Proposed first as a mock: what follows the Colossus's fall until the real ending exists. `presentation/ui/chapter_end_card.tscn` and `.gd`
(the welcome card's look: the ornate panel, a Cinzel title, Pixelify lines) with draft text in `data/dialogue/chapter1_end.json`
(CHAPTER 1 COMPLETE, ROOTS, two lines, KEEP EXPLORING / RETURN TO TITLE; the owner rewrites it). Review:
`presentation/review/chapter_end/capture_chapter_end.gd` (real Rootcrown, the Colossus felled by a real swing, Totoy walking up, the card
a mock fading in 160 ticks after the fall), `tools/art/make_chapter_end_review.py`, `chapter_end_sheet.png` and five stills;
`chapter_end.gif` (7.6 MB) stays out of git.

## Kills that react to the killing blow, wired (2026-11-29, Claude, committed f49b3798)

Owner: "Wire, no hit-stop". `kill_effects.gd` is the game's own now (slice, ash, stars, shatter; flash, bits, a short shake); the old
death puff and ring are retired for normal mobs, bosses keep theirs. No hit-stop. The smoke checks the reactions and the look of every
kind of killing blow (HIT FEEDBACK OK). The wired game matches the approved mock (362 of 382 pictures identical, the rest a few debris
pixels and the herb popup's timing). Full harness: exit 0, all 58 suites passed.

## Kills that react to the killing blow, proposed (2026-11-29, Claude, committed f49b3798; approved without hit-stop)

Part 3 of the hit feedback. New `presentation/explore/kill_effects.gd`: slice (blades), ash (lightning, Spirit Lantern), stars (the Star
Staff, after the owner asked about staff kills), shatter (blunt); a white flash, leaf/sap/dirt bits and a short shake on every kill;
bosses keep their deaths. `explore_scene.gd` got an inert `kill_effects` hook (null in the game). Real-game GIFs from the same forest
fight, with and without a 4-frame hit-stop (`presentation/review/hit_feedback/kills_*.gif`, `kills_boar_closeup.png`). Not wired.
Plan: [[PLAN_hit_feedback]].

## Hit feedback wired: damage numbers, hit counter, the mob bar and level (2026-11-28, Claude, committed 9ac8a9b6)

Owner: "Yes, wire them". In the game: `hit_numbers.gd` (chunky numbers per hit, kills and counters bigger, "xN HITS"), the new bar
and level badge over every mob with its drain chunk (`MobView.draw_bar`, `bar_drain.gd`); the old mob numbers and the old bar and
"L1" label are retired. New `tests/smoke_hit_feedback.gd` (HIT FEEDBACK OK). The wired game matches the approved run pixel for pixel
(280 pictures). Full harness: exit 0, all 58 suites passed (57 and the new smoke).

## Hit feedback proposed: damage numbers, hit counter, the mob bar and level (2026-11-28, Claude, committed 9ac8a9b6; approved)

The owner sent a TikTok devlog as a reference (damage text, mob health bars, satisfying kills). New, not wired:
`presentation/explore/hit_numbers.gd` (chunky pixel numbers per hit, bigger counters and killing blows, "xN HITS"),
a target bar at the top (dropped: the owner, "remove the hp bar at the top of the screen just improve the healthbar and lvl design on
the top of the mob"), so `MobView.draw_bar` (off by default) redraws the bar over each mob with a framed level badge and a drain
chunk (`presentation/explore/bar_drain.gd`). Shown as a real-game before/after GIF of the same fight and a 4x close-up
(`presentation/review/hit_feedback/`). Gold and red stay off them (combat cues). Kills (slice, ash, hit-stop) are part 3. Plan:
[[PLAN_hit_feedback]].

## Step 5: effects for the five other attacks kept from the arena, in the game (2026-11-28, Claude, committed 65476296)

Owner judged real-game GIFs (`capture_5.gd -- --gifs`: each attack with its warning, the hits and the proposed effect as a mock),
then "Wire all five". `fx_colossus_slam_1..15` installed (PixelFX ground-slam); `colossus_view.gd` plays the Slam's and each Combo
blow's impact, stone shards round the Stomp's ring and along the Shards' lanes, pale dust trailing the Charge. Every Colossus attack
now has its own effect. Smoke COLOSSUS OK (all ten forced attacks play their effect). The wired capture matches the mocks except for
depth (`presentation/review/colossus_5/colossus_5_mock_vs_wired.png`). The five GIFs are 6 to 8 MB each and, with the sweep's two in-game GIFs (10 MB each), stay out of git (untracked in their folders).
Details: [[PLAN_colossus_step5]].
Full harness: exit 0, all 57 suites passed.

## The Gold Sweep's arm swing reworked, and its dust, in the game (2026-11-28, Claude, committed 65476296)

Owner asked for "a gif with full effect even the gold mark" (`presentation/review/colossus_sweep/capture_sweep.gd`: the real game,
the swing and dust mocked, `colossus_sweep_in_game.gif`), then "Looks good, wire it". Wired: 89 body frames installed (only the
Sweep's changed; the rim seeds now follow frame names), `fx_colossus_dust_1..8` (PixelFX blunt-hit, pale stone), the swing timing
and the dust across the real cone in `colossus_view.gd`; atlas 2048x6320. Smoke COLOSSUS OK (89 frames, the Sweep plays its dust).
The wired capture (`colossus_sweep_wired.gif`) matches the approved mock pixel for pixel through the swing. The other five step 5
effects (Slam, Combo, Stomp, Shards, Charge) are still proposals. Full harness: exit 0, all 57 suites passed.

Owner asked whether the arm swing is a proper animation (it was not: 2 strike frames in about 3 ticks, the arm ending limp, no
trail), then "Yes, rework it". `tools/art/rig_colossus.py`: arm shortening and motion smears; the Sweep now 2 windup, 4 swing
(an arc across the chest, the body twisting, a pale smear) and 2 recover frames. Before/after GIF at the real timing (and slowed):
`presentation/review/colossus_sweep/`. Not installed or wired. Details: [[PLAN_colossus_step4]].

## Step 5 proposed: effects for the six attacks kept from the arena (2026-11-28, Claude, committed 65476296)

Owner: "Effects first". Gold Slam, Combo, Stomp, Sweep, Shards and Charge had only sounds and shakes. Proposed (a labelled mock
over the real fight, `presentation/review/colossus_5/colossus_5_effects.png`): PixelFX `impacts/ground-slam` in stone with the
song's blue for the Slam and each Combo blow; the approved stone shards round the Stomp's ring and racing along the Shards' lanes;
PixelFX `impacts/blunt-hit` as pale dust across the Sweep's cone and along the Charge's lane. `tools/art/import_pixelfx.py` gained
the two renders and `--only <name>`. Nothing wired. Plan: [[PLAN_colossus_step5]].

## Step 4c: the Colossus's rigged body in the game (2026-11-28, Claude, committed fefb3742)

**Owner's playtest of the new body (2026-11-28): "yeah its good for now".** No changes asked for.

Owner: "Approve, do 4c". The 86 frames are installed (`tools/art/rig_colossus.py --install`: `art/src/colossus_<set>_right_<n>.txt`,
`presentation/explore/colossus_frames.json` with fists and chest per frame); validate, build (atlas 2048x6294), preview (26 pages),
import; the contact sheets' `.import` files restored from HEAD. `colossus_view.gd` picks the frame from the snapshot only
(`body_frame`: state, state_ticks, `attack_id`, its warnings' ticks), the stand-in's offsets are gone, the chest light follows the
frame, the boulder is held overhead then thrown (still lands on the warned tick), the appearing breaks the floor (shards, dust,
stomps, shakes), and the camera keeps its reach in view where it fits. Core: `COLOSSUS_WAKE_TICKS` 90 -> 150. Smoke checks every
body frame and the appearing, attacks and death playing (COLOSSUS OK); core 609 pass. Real captures:
`presentation/review/colossus_4c/colossus_4c_body.png` and `colossus_4c_appear.gif`. Details: [[PLAN_colossus_step4]].
Full harness (`python harness/checks/run_tests.py --worktree . --timeout 400`): exit 0, all 57 suites passed. Not judged by me: how the
body feels in motion (the owner's playtest).

## Step 4b: every body frame of the Colossus (2026-11-28, Claude, committed fefb3742; approved)

Owner: "Approve, do 4b" (the 4a look and the appearing approved). `tools/art/rig_colossus.py --frames` now poses all 86 frames
(sleep 2, appear 25, idle 4, walk 6, slam 6, sweep 5, shards 4, stomp 4, charge 5, snare 4, boulder 3, grab 4, broken 2, stagger 2,
roar 2, death 8) into `art/reference/colossus_body_v1/frames/` with `frames.json` (feet, fist and chest attachment points, the
appearing's ticks). New in the rig: arm offsets, shoulders as a part, clipping, the crumble (stone-shaped chunks and a heap of
outlined stones). All frames pass the art rules. `tools/art/make_colossus_4b_review.py`: two sheets and 17 GIFs at real timing in
`presentation/review/colossus_4b/` (PREVIEWS composited by Python). Nothing wired, no game file changed. Which attack plays which
set, and step 4c: [[PLAN_colossus_step4]].

## Step 4a: the Colossus's body rigged from the approved concept, and its appearing (2026-11-28, Claude, committed fefb3742; approved)

Owner: "OKAY LETS START ALSO WE NEED AN ANIMATION WHEN HE IS APPEARING" (step 4 by the recommended way: rig the approved concept).
New `tools/art/rig_colossus.py`: the concept's golem cut into six parts (two arms, head, two root legs, body), posed at the concept's
size, shrunk to 116 px and snapped to Totoy 36 (no gold or red, hard alpha); the song's light in four states; a rim of broken
earth while sunk. 16 poses in `art/reference/colossus_body_v1/` (key poses and the ten of the appearing). New
`tools/art/make_colossus_4a_review.py`: `presentation/review/colossus_4a/colossus_4a_poses.png`, `colossus_4a_appear.gif` (the
appearing at game speed: a mossy mound, the song wakes, the fists burst out with stone shards, it pulls itself up and roars;
proposed 2.5 s, `COLOSSUS_WAKE_TICKS` 90 -> 150) and `colossus_4a_slam.gif`. PREVIEWS composited by Python on the ground painting
(not the game renderer). Nothing wired, no game file changed. Plan and next steps: [[PLAN_colossus_step4]]. Waits for the owner's
yes on the look and the appearing.

## Step 3c built: the Briar Ring and the Song Flare, with their PixelFX effects (2026-11-28, Claude, committed 74d9d25f)

**Owner's playtest of the whole step 3 fight (2026-11-28): "ITS GOOD NOW".** No tuning asked for. Next: step 4, the real body
frames (the plan is put to the owner before anything starts).

Owner: "Yes, wire them" (the 3c effects). Wired: the Briar Ring's wall (`fx_colossus_thorn`, the approved root thorns, about 50 round
the safe circle 12 px outside it: rising as the briars stand, holding, sinking over their last 16 ticks); `fx_colossus_song_shard_1..11`
(the thorn burst in the song's blue, one every 56 px on each Song Flare ring as it strikes); `fx_colossus_song_burst_1..23`
(`arcane/mana-burst` in the song's blue: it gathers in the chest 12 ticks before the gold blow and blows out on it, parried or not).
All by `import_pixelfx.py --install`, played by `colossus_view.gd` from the snapshot, depth-sorted. Atlas 2048x5448, contact
sheets 24 pages (24 new). `smoke_colossus.gd` checks the wall (40+ thorns), the shards and the burst play, and no frame is missing.
The sheet `presentation/review/colossus_3c/colossus_3c_attacks.png` is now all real captures.

Owner: "Start 3c" (after "commit then tell me what next": the 3b effects are committed as 5ce0a05d and pushed; its full harness run
passed). **Core** (`core/colossus.gd`, `core/tuning.gd`): **Briar Ring** (`COLOSSUS_BRIAR`): when a phase begins (60 % and 25 %; one blow
that skips to 3 raises one), a red ring warning round the encounter's centre (512,410) whose inside (170 px) is safe; it warns 270 ticks
(4.5 s; the farthest walk in from the clearing is 240 px, first set to 240 and lengthened when the test showed no margin), then stands
600 ticks and hurts 8 every 48 ticks (just past the hurt window) outside. It is `Colossus.briar`, kept apart from the attack's warnings
(it outlives attacks, breaks and drags; defeat and the boss's fall end it), drawn through `all_telegraphs()`. **Song Flare** (phase 3,
row `song_flare`): three red rings round the body, 52-88, 112-148, 172-208 px, striking at 50, 68 and 86 ticks (x0.85), then a gold
blow of radius 120 at 140 ticks (35 damage) that any parry turns into a posture break (`parry_posture` 100).
**Presentation:** the Briar Ring's warning (its red fill outside the circle) has no marker; while the briars stand, the safe circle's
edge stays drawn red and unlit (the warning alone vanished at its strike, which would have left a 10 s danger invisible). Strike
sounds: flare `golem_beam`, briars `golem_stomp`.
**Tests:** `test_colossus.gd` 28 (the flare joins every per-attack check, its rings each checked on their own beat; new: its gaps
and the early parry that breaks it; the Briar Ring rising, hurting outside only, replaced at phase 3, gone after 10 s and with the
boss; a flood of the whole clearing proving the walk in fits the warning). Core 609, 0 failed. `smoke_colossus.gd` raises a Briar Ring
and plays a Song Flare through the real scene (OK). Two test mistakes of mine fixed on the first run.
**Effect proposals** (`presentation/review/colossus_3c/colossus_3c_attacks.png`, `capture_3c.gd`, `tools/art/make_colossus_3c_sheet.py`;
new PixelFX renders `song_shard` (thorns in the song's blue) and `song_burst` (`arcane/mana-burst` in the song's blue) by
`import_pixelfx.py`): a wall of the approved root thorns round the safe circle; sparse song-blue shards on each real flare ring (dense
ones, 26 px apart, hid the hero standing in a gap, so 56 px); the mana-burst at its chest for the gold blow. All three are wired now
(the paragraph above).
Full harness on the finished 3c (after the art rebuild): `python harness/checks/run_tests.py --worktree . --timeout 400`, exit 0,
all 57 suites passed. Not checked by me: whether the fight is fun and the effects look right in play (the owner's playtest).

## 3b effects: every PixelFX effect of the three new attacks is wired (2026-11-27/28, Claude, committed 5ce0a05d)

Owner 2026-11-28: "Yes, wire it" (the reworked root-arm). `import_pixelfx.py --install` now also renders `nature/vine-whip` (pale
root, the song's blue thorns) at 13 angles, every 15 degrees from -90 to 90, through the new `tools/art/pixelfx_render.mjs` (PixelFX's
own renderer has no margin and cut the turned vine off; the helper only calls the checkout's fxlib), renders kept in
`.godot/pixelfx_arm_renders/` (ignored, remade on demand), 15 PixelFX frames kept per angle (frame 15 is the lash), each cropped
tight: `art/src/fx_colossus_arm_<0..12>_<1..15>` (195 sprites). `colossus_view.gd` grows it out of the floor 40 px along the Grab's
lane during the warning, lashes on the blow's tick (parried or not), then slides back; a lane pointing left draws the mirrored right
half (`ArenaAnimation.destination`), so it is never more than 7.5 degrees off the real lane. Atlas now 2048x5188 (limit 8192);
contact sheets grew to 23 pages (21-23 new). Smoke checks every arm frame and that a forced Grab plays it.

Owner 2026-11-28: "Option B" for the ring of shock. Wired: `fx_colossus_shard_1..11` (PixelFX `nature/thorns` in stone, from
`stone_thorn` by `import_pixelfx.py --install`); `colossus_view.gd` sets 14 round the middle of the ring's real band (radius 56, the
band 40..72) when the ring strikes. Smoke checks the shards play. Option A (frost-nova, flat) dropped. The full harness run started
on 2026-11-27 died from `smoke_road_aspects` on: Windows could not start Godot any more (exit codes 0xC0000142 and 0xC000026B,
the session shutting down while the work was stopped); every suite before it had passed. It was rerun after option B (result in
the next lines).


Owner: "Yes, do that". `tools/art/import_pixelfx.py --install` writes `art/src/fx_colossus_thorn_1..11` (burst, short hold, sink:
the long hold looked like a lane still dangerous), `fx_colossus_stone_spin_1..18`, `fx_colossus_stone_land_1..21` (boulder cut at
alpha 240 so its dust no longer becomes dark blobs); atlas, contact sheets and import done. `colossus_view.gd` plays them: thorns
along every snare lane (depth-sorted items), the stone spinning on its arc with a growing floor shadow, the landing at the crater.
`tests/smoke_colossus.gd` checks every effect frame and that a forced snare and boulder play them (OK). Proposals, not wired
(`presentation/review/colossus_3b/colossus_3b_attacks.png`): ring of shock A (frost-nova stone shards at reach 72, flat) or B
(14 stone shards round the real ring); root-arm reworked (pale root, blue thorns; still faint). The full harness was started
before the last thorn/landing change; rerun it before committing. Not committed.

## Step 3b built: phase 3 and three new attacks; their effects proposed with PixelFX (2026-11-27, Claude, committed 94d6abfb)

Owner: "Start 3b now", then, seeing my first effect mock-ups made from existing sprites: "are you not using the pixel effects skill
tha w install??". It is the PixelFX clone (`C:\Users\Admin\Desktop\Projects\pixelfx`, MIT, commit 5294518); its `skills/pixelfx/SKILL.md`
is not registered as a Claude Code skill, so no session loads it by itself. The tools run (`tools/list.mjs`, `tools/render.mjs`,
`tools/lib/fxlib.mjs`, `png.mjs`) and the effect code were read first: local files only, no network, no install; ffmpeg not present
(no GIFs). Its "Publish it on Patch" section was ignored, as noted before.

**Core:** `core/colossus.gd` + `core/tuning.gd`: three phases (`COLOSSUS_PHASE_HP_FRACTIONS` 0.6 and 0.25, cooldowns 40/24/20, a blow
can skip straight to 3 with one roar); `root_snare` (red lane 240x28, phase 1+), `boulder_toss` (red circle r40 where he stood,
phase 2+), `heartroot_grab` (gold lane 220x20, phase 2+, an early parry adds 60 posture); follow-up warnings that begin when the
first strikes (`build_follow`: the snare's second lane aimed where he went, 30 ticks; the boulder's ring of shock 40..72 round the
landing, 40 ticks, 12 damage). The second lane strikes inside the 45 ticks a wounded hero cannot be hurt, so it only catches a dodge.
**Presentation:** strike sounds (snare `golem_stomp`, boulder `golem_slam`, grab `golem_sweep`), shake and dust for the boulder,
dust at a ring's centre. No new visuals wired.
**Tests:** `tests/core/test_colossus.gd` 25 (new: the grab's parry, the snare's second lane, the boulder and its ring, phase 3 and
the skip; the way-out test now covers phases 1-3 and the follow-ups); `tests/smoke_colossus.gd` reaches phase 3 and sees a 3b
attack. Three test mistakes of mine fixed on the first run (a follow-up counted as a repeat; stepping into the crater while the
stone still landed; expecting a second hit through the hurt window). Full harness passed (Python, import, core 606, all smokes).
**Effect proposals (PixelFX):** `tools/art/import_pixelfx.py` renders `nature/thorns` (count 1), `nature/boulder`,
`nature/vine-whip` (angle 0.24, as a mossy root) and `impacts/heavy-landing` (no actor) with Totoy 36 ramps (no gold or red; the song's
blue for the thorns' glints), snaps every frame to the palette with hard alpha (alpha >= 128), cuts the thorn's foot, the stone's
spin and its landing, and keeps PixelFX's own sheets in `art/reference/pixelfx_colossus_v1/` (+ `sources.json`, about 300 small
PNGs; trim before committing). `presentation/review/colossus_3b/capture_3b.gd` draws them on the real lanes (sheet
`colossus_3b_attacks.png`, `tools/art/make_colossus_3b_sheet.py`). Seen: the thorns and the stone read well; the ring of shock is
side-view and nearly gone after hard alpha; the root-arm is thin and dark at night; PixelFX's see-through dust becomes solid grey
puffs. Nothing wired; the owner decides.

## Step 3a built: the Colossus fights in Rootcrown; victory cutscene storyboarded (2026-11-27, Claude, committed 94d6abfb)

Owner: "lets do the 3a but in victory after defateing the golem we should do a cut scene", then "i also like your proposal" (the
seven recommended choices of [[PLAN_colossus_step3]]: 116 px body, a camera that frames it, the hero outlined behind it, the sweep
stays gold, glowing night warnings, the climb closes during the fight, the story uses Rootcrown only after step 4). The session
switched to Opus partway ("use opus on that task"); nothing was lost.

**Core** (headless, deterministic):
- `core/colossus.gd` (new): the road's Colossus, a `core/mob.gd` with its own rules: asleep and rising cannot be hurt; the arena's
  armour, posture, counter and Edge rules (`receive_hit`, `posture_of`); parries; six attacks from `Tuning.COLOSSUS_ATTACKS` (gold
  slam, sweep (gold), red shards, red stomp, gold combo of three, red charge that carries the body); attacks only a hero it can
  be seen whole with (`sees`), never the same twice running, its own seeded picks; phase 2 at 60 % (roar, combo and charge join,
  warnings x0.85); Reaper's Coil stuns it 45 ticks without a counter window; a solid body (`push_hero`).
- `core/mob_field.gd`: makes, steps and hands hits to it; encounter `seal` circles (solid while the fight is on); `living()` and the
  swing skip what cannot be hurt; views add `view_extra()` and `sealed`/`seal`. `core/mob.gd`: `is_targetable`, `view_extra`,
  `on_hooked`, `on_released`, `coil_stun_ticks` (same behaviour as before for every other mob). `core/explore_skills.gd`: the chain
  uses those hooks; the Stone Ward passes `ward_stored`. `core/explore_core.gd`: the seal joins the colliders (`_build_obstacles`,
  `_sync_seals`; events `arena_sealed`, `arena_opened` in `core/game_event.gd`). `core/tuning.gd`: `MOBS.colossus`, `COLOSSUS_*`.
- Rootcrown data: encounter `rootcrown` (the Colossus at 512,378; eight seal circles at y 680 across the climb) in
  `data/scenes/rootcrown_layered_props.json` and `presentation/maps/rootcrown_layered.tscn` (regenerated `--reset`, bake round
  trip identical); `tools/art/make_rootcrown_art.py`, `tools/godot/generate_map_scenes.py` and `bake_lib.gd` carry `seal`.

**Art:** the stand-in `art/src/colossus_idle_right_1.txt` (144x120, anchor 72,118; the approved concept's golem cut and snapped by
the new `tools/art/make_colossus_standin.py`, no generator, no credits); validate, build and preview run (atlas and contact
sheets rebuilt; the sheets' `.import` files restored from HEAD; two were locked once and restored on a retry).

**Presentation:** `presentation/explore/colossus_view.gd` (new): the still moved per state (asleep half sunk and dim, rising out of
the ground, bob, windup lift, strike drop, broken sag, stun and roar shake, sinking when it falls, white on a hit), the fight camera
(`fight_view`; it eases in and out only when the framing switches, so there is no lag behind a dash elsewhere), the hero's outline
behind it, its warnings' edges drawn unlit 2 px, its chest light, the arena's strike sounds, shake and dust. Hooked into
`explore_scene.gd` (drawables, `_draw_item`, warnings, camera, lights: when the 48 entries are full the props' lights out of view give
way, hit sparks on its side, `POSTURE_BROKEN` shake, toast "THE GUARDIAN FALLS", debug key Y clears its win so it can be fought
again), `explore_hud.gd` (the arena's `boss_panel.tscn`, unedited, parked top right), `village_audio.gd` (rise `golem_stomp`, fall
`golem_slam`, break `posture_break`). `presentation/arena/telegraph_view.gd`: markers clamp to the scene's size, not the arena's.

**Tests:** `tests/core/test_colossus.gd` (21: waking, invulnerable rising, the seal and its reset on defeat, the solid body, armour,
counters and Edge, posture per hit kind, a real swing, every attack hurts once and only after its warning, gold parried and red not,
the early parry, the combo, the charge's run, a way out of every warning in both phases, sight, phase 2, no repeats, Reaper's Coil,
Stone Ward, the fall and CONTINUE, determinism); `tests/smoke_colossus.gd` (the real scene from sleep to the fall and Y's replay);
`tests/core/test_rootcrown.gd` now expects one encounter. Four of my own test mistakes were fixed on the first run (a loadout needs
three Aspects; a cooldown the helper had held; the stun counts the release tick; "a way out" must allow stopping short).

**Pictures:** `presentation/review/colossus_3a/` (`capture_3a.gd`, sheets by `tools/art/make_colossus_3a_sheets.py`):
`colossus_3a_fight.png` (real captures) and `colossus_3a_victory_storyboard.png` (4 beats; 2 and 3 mock-ups). The cutscene is
proposed in [[PLAN_colossus_step3]] ("Victory cutscene"), not built.

Seen in the captures, for the owner: right after it wakes the hero is 170 px below it, too far for one screen, so its head is cut
until he comes within 75 px of its feet (it only attacks from there); every hit flashes the whole body white for 4 ticks (the mobs'
rule), a lot of white on a body this big; the boss panel's name is red (the arena's panel as it is).

Checks: `python harness/checks/run_tests.py --worktree . --timeout 400` passed (Python tests, Godot import, core tests 602 with 0
failed, all 54 headless smokes including smoke_colossus). Not verified: the feel, the difficulty and the numbers (only play shows
them), the sounds by ear. Committed with 3b (94d6abfb). Owner afterwards: "we will do the story board cut scene last", then "Start 3b now".

## Rootcrown playtest passed; step 3 plan and mock-ups for the owner (2026-11-27, Claude, nothing built into the game)

Owner played the updated Rootcrown (debug key Y): "its good for now, wahts our next step". No problem was reported. The playtest
console held no error during play; when the game closed it printed a leftover-texture message
(`~CompressedTexture2D ... RenderingServer ... is null`, one small texture leaked). It appears at exit only; not investigated or
fixed.

Step 3 (the redesigned Colossus in the road engine) is **planned, waiting for the owner**: [[PLAN_colossus_step3]] (seven
decisions, the numbers, what is built in 3a/3b/3c). New files, all review material:
- `docs/previews/colossus_step3/` (6 labelled sheets, `shots.json`, `mock/` stand-in boss at 102/116/130 px cut from the approved
  concept `art/reference/rootcrown_v1/colossus_concept_1.png`; no image generator used, no credits);
- `tools/art/make_colossus_step3_preview.py` (stand-in, shot list with the proposed numbers, escape check, sheets);
- `presentation/review/colossus_step3/capture_mockup.gd` and `mockup_scene.gd` (the real Rootcrown scene with the stand-in, a mock
  chest light, the game's warning code, the proposed camera and outline).

Found while planning (not fixed yet): `telegraph_view.gd` clamps warning markers to the arena's 800x480, wrong on the 1024x720
Rootcrown; Rootcrown uses 38 of 48 light entries and later lights drop without a warning; the sweep is gold in the game (the
owner asked on 2026-10-16) while [[GAME_DESIGN]] and the [[FINAL_SCENE_chapter1]] table say red; the combo has two blows, the
plan table three. A first Song Flare draft left only a 2 px safe strip between rings; fixed to 12 px before showing it.

Capture gotchas met: `set_physics_process(false)` must come after the node is ready (ready turns it on again); a texture made in
a draw call must be kept in a variable; `draw` signal handlers run before a script's `_draw`, so the mock overrides `_draw`.

Checks: headless import clean, Python tests 55 OK, `validate_art.py` OK. The full harness was not run (no game code, scene or
art source changed). Not verified: feel, difficulty, the HUD over the fight view. Not committed.

## PixelFX cloned for later effects work (2026-11-26, Claude, nothing used yet)

The owner cloned `patch-gg/pixelfx` (MIT, commit 5294518) to `C:\Users\Admin\Desktop\Projects\pixelfx`, outside this repo, after
Claude read it on GitHub: 244 code-made pixel effects, Node only, no install scripts, ffmpeg optional (not installed). Plan for
step 5 (the boss effects): render chosen effects with Totoy 36 ramps (`--opts '{"palette":[...]}'`, `--sheet`), then an importer
snaps them to the palette with hard alpha into `art/src` frames; its glow layer and translucent smoke are dropped (the game's own
lights do glow). Read each file before running it. Ignore the skill's "Publish it on Patch" section (an advertisement, it installs
a CLI with curl | sh). Show the owner every effect before wiring.

## Claude works alone: Codex notes, router and config removed (2026-11-26, Claude, committed on the owner's "Yes, commit")

Owner: "remove all docu and other thing related to other ai like codex since i run out of subscription you will do this project alone". From now on Claude builds every folder (`core/`, `presentation/`, `art/`, `tools/`, `harness/`, tests, docs) and reviews its own diffs; the owner designs, approves art from pictures, playtests and merges. Older STATUS entries ("while Codex is out", "Codex task", cross-reviews) are history and were not rewritten. Every deleted file is in git history before this change, e.g. `git show c63b6596:docs/CODEX_TASK_warden_mob.md`.

Deleted (Codex-only):
- 20 notes in `docs/`: `CODEX_NEXT_SESSION.md`, `CODEX_NEXT_SESSION_warden.md` (it had uncommitted Codex edits; its facts are in [[WARDEN_INTEGRATION]]), `CODEX_BATCH_2026-10-27.md`, `CODEX_HANDOFF_root_hollow_props.md`, the 14 `CODEX_TASK_*.md`, `CROSS_REVIEW_hollow_trial.md`, `CROSS_REVIEW_thornback_v3.md`; and `ROUTING.md` (the two-agent routing plan).
- `presentation/PROP_COLLISION_HANDOFF.md` (an old Codex-to-Claude request; solid props exist since).
- `.codex/hooks.json` (Codex's graphify hook).
- The harness dispatch: `harness/router.py`, `harness/lib/` (engine, runner, review, labels, tiers, ownership, tasks, logbook, gitutil, checkrun, config), `harness/config.json` (agents, models, label rules, folder ownership), `harness/prompts/` (builder and reviewer prompts), `harness/tasks/`, `harness/logs/`, `harness/checks/check_ownership.py`; their tests `tests/harness_tests/test_engine.py`, `test_routing.py`, `stub_agent.py`.
- `AGENTS.md`: folded into `CLAUDE.md`; nothing read it except comments, now pointing at `CLAUDE.md`.

Rewritten:
- `CLAUDE.md`: the one rule file. Same project rules and section numbers as `AGENTS.md` (fixed decisions, the core/presentation boundary, art pipeline, Godot commands, working rules), without the roles table, folder ownership, cross-review and "describe it for the other agent"; adds the owner's standing rules (commit on the owner's word, own hunks only, no Co-Authored-By, push after commit, picture first) and the full test run; one graphify section.
- `CLAUDE.md`, after the owner asked whether all the rules moved over: a new section 8, "Presentation, maps, art and audio", with the conventions the presentation and art side worked by, gathered from the deleted Codex notes and checked against the code: layered maps (ground-only floors, walkable guides, what registering a scene touches, the 48-light cap, `mixed_lights`), props (the files a type needs, padding above the base only, state pairs from the snapshot, y-sort, scale, reuse), presentation (draw only what the core says, the animation tables, missing-frame fallbacks, dialogue text from data, the owner's editor edits win, effects that read at night and follow real range), audio (sources.json and README with honest credits, warnings stay loudest), tests and pictures (throwaway save, FAIL and exit 1 rather than `assert()`, real-renderer captures, labelled fixtures, image-generator provenance). Section 1 now carries the review checklist the removed router gave its reviewer (core, presentation, art, tests). The art-pipeline skill's Python test count is now 55.
- `docs/HARNESS.md`: what is left (`harness/checks/`), which checks fit which change, a short history of the removed router. `harness/README.md` likewise.
- `harness/checks/_common.py`: the Godot path is a constant (`HARNESS_GODOT` still overrides it) instead of `harness/config.json`. New `tests/harness_tests/test_checks.py` (5 tests: time limit, Godot path, no dispatch code left).
- `docs/WARDEN_INTEGRATION.md`: now the one Warden note: look rules, the core interface presentation reads (mob view `guarded`/`attack`/`attack_id`, the `guarded` hit flag, attack shapes and timings, the chain; checked against `core/mob_field.gd` and `core/tuning.gd`), frames, effects, sound rules, and how the art got here.
- `docs/GODOT_EDITABLE_PLAN.md`: decision 4 is now "Claude does all of it"; the phase 1 renderer wiring steps (instancing prop scenes, flip, pixel exactness, state pairs, the props gallery) moved in from the deleted task note, still to do.
- `docs/INDEX.md` (its uncommitted Codex lines folded in), `docs/HANDOFF.md` (START HERE says Claude is solo; the Codex blocks and the work-split rule replaced).
- Codex wording only: `docs/architecture.md` (line 3's change rule, "Presentation to do (Codex)", "while Codex is out", three factual lines about the forest and glade art; its other uncommitted edits untouched), `PROJECT_BRIEF.md` (a "historical" banner only; its other uncommitted edits untouched), `docs/PLAN_hollow_trial.md`, `docs/PROGRESSION_PLAN.md`, `docs/LAYERED_VILLAGE_FOREST.md`, `docs/CHAPTER1_PLAN.md`, `docs/CLAUDE_TASK_explore_hud_values.md`, comments in five tools and four tests (one test renamed: `test_the_room_uses_the_registered_props`), `.claude/skills/totoy-art-pipeline`, `.gitignore`, `.graphifyignore`.
- Memory notes: "Codex limit cover" replaced by "Claude works alone"; the stale layered-pilot note removed; the handoff, editable-migration, chapter-steps, style and never-swap notes updated.

Kept as history (not rewritten): older STATUS entries, `presentation/review/*` and `art/reference/*` review notes (some link to deleted notes), `docs/decisions/` (0001 still names `AGENTS.md` section 5, now `CLAUDE.md` section 5), the owner's `docs/GAME_DESIGN.md` (mentions `AGENTS.md` in its plan), `docs/previews/character_menu_README.md`, and the three `docs/CLAUDE_TASK_*.md` notes for done work. The branch keeps its name `agent/codex/progression`.

Small open items found in the deleted notes (not verified further):
- The road HUD shows no Edge or Aspect timers: the road snapshot does not expose them yet ([[CLAUDE_TASK_explore_hud_values]], open).
- A number cut behind the level badge in the Hollow Trial's chest capture (left for "the HUD pass").
- The debug gate toggle (G) may save twice (an old review note; not checked).

Checks: `python harness/checks/run_tests.py --worktree . --timeout 400` passed (Python 55 tests: 94 before, minus the 44 router tests, plus the 5 new ones; Godot import; the core tests; all 53 headless smokes). Obsidian vault: every [[link]] in `docs/` resolves (one old STATUS link to the deleted Warden note now names the file and points to [[WARDEN_INTEGRATION]]; `docs/.obsidian/` untouched). `python -m graphify update .`: 3024 nodes, 7197 edges. Not checked: the game in a window (nothing in the game changed).

## Rootcrown v2 built into the game (2026-11-26, Claude, debug key Y)

Owner: "Yes, build it" (tower kept as approved, shown whole by a camera pan in the story moments). `rootcrown_layered` is now
v2 (the first build stays in git history, d002faac). `python tools/art/make_rootcrown_art.py` (rewritten for v2) installs:
- the floor `presentation/forest/rootcrown_layered_ground.png` (1024x720) = the approved `docs/previews/rootcrown_v2/floor.png`,
  checked in Totoy 36 without gold/red (22 colours);
- the tower as the state pair `rootcrown_tower_dark`/`_lit` (art/src 128x152, defs 123x152 with the padding trimmed in
  `presentation/common/prop_art.json`, anchor 63,152, four colliders on the stone drum only: roots, shed stones and ferns are
  walkable), each state its own moonlight cast shadow `fx_shadow_rootcrown_tower_{dark,lit}_1` (+ `_flipped_1`, both cast by the
  unlit silhouette) and contact shadow in prop_art.json and `art/reference/shadow_layers/manifest.json`; light sockets moved
  onto the new art in `presentation/common/local_lights.json` (lit: the flame, pixel 61.5,30.5; dark: the runes, 59.5,90);
- removes the 12 first-build props (`rootcrown_stone_*`, `_lantern_*`, `_rubble_*`, `_roots_*`, `_briars_*`: art/src,
  art/build/sprites, presentation/props);
- writes `data/scenes/rootcrown_layered_props.json`: 100 placements (the beacon plus 99 existing forest props, as in the approved
  pictures), the walkable outline traced from the floor's own earth (68 points: the clearing, the tower's forecourt and grass
  mound, the climb; 8 px kept round the fight floor), entry `glade_side` (512,698), exit `to_glade` on the bottom edge
  (x 476..562) to the glade's `rootcrown_side`, checkpoint `rootcrown_layered_stair` (512,656), the beacon at (512,204) on
  `flag:cleared_rootcrown`.
Then: validate/build/preview art, `generate_prop_scenes.py` (the two tower scenes deleted first so they are written fresh; the
22 `hollow_trial_*` scenes it reformats restored from git), `generate_map_scenes.py --only rootcrown_layered --reset`, Godot
import, `bake_maps.gd` and `bake_props.gd` (round trip identical). Also: firefly regions for the new layout
(`presentation/common/ambient_regions.json`), the actors' ambient matched to Root Hollow's (`explore_scene.gd` AMBIENT).
Tests: `tests/core/test_rootcrown.gd` (1024x720, boss start 512,378, the 624x344 fight floor open with and without the flag);
the two shadow-catalogue tests (`tests/test_separate_shadow_layers.py`, `tests/test_village_sprite_import.py`) now include
`prop_defs_rootcrown.json`, as they did Root Hollow's. Capture script: `presentation/review/rootcrown_v2/capture_rootcrown.gd`. Full harness passed (Python 94 tests, Godot import, 581 core
tests, 53 smokes).

Owner's first play of v2 (2026-11-26): "can you place this lamp more on the grass, also our dirt ground looks empty", then "move
the lamp more down". Owner: "yes put it in and remove the post light". In the game now (`make_rootcrown_art.py`, map scene regenerated, bake
round trip identical): the two stone lanterns (`forest_pedestal`) moved off the climb's dirt onto the grass beside the
lamp posts at its foot (PATH_X-100, 690 and PATH_X+108, 692), and 62 small grass islands stitched into the earth
(`grass_islands` in `make_rootcrown_v2_preview.py`: 12..30 px across, a few up to 48 near the edge, more towards the edge; flat
walkable ground; the walkable outline ignores them). Functional fix from the console of that play: the scene dropped 5 of its
21 light sockets ("Environment light budget: dropped 5 fixture(s), limit 32 entries"). The light limit is now 48 entries
(`EnvironmentLight.MAX_LIGHTS` and the arrays and loop in `presentation/common/overhead_light.gdshader`); every other scene uses at
most 18, and the same slots carry the fight's moving lights, so the boss step must keep an eye on the budget. Smokes for scenes
and lights passed with no budget warning. The two lamp posts (`forest_lantern_post`) at the foot of the climb are removed (read
as "the post light" = the posts; 98 placements, 19 light sockets). In-game captures with the night light:
`presentation/review/rootcrown_v2/rootcrown_*.png` (climb, tower_front, tower_side, fight_middle, west_edge, east_edge, map_dark,
map_lit, tower_lit), no light warning in the console. (The "TASK COMPLETE +0 EXP" line in them comes from the capture setting the
debug flags directly, not from play.) Not committed.

## Rootcrown v2: the beacon tower pictures (2026-11-25, Claude, nothing wired)

Owner: "Yes, do tower picture". Two Higgsfield pictures (nano_banana_2_1, 3 credits, 16.5 left), the only reference a sheet of
existing forest props (`art/reference/rootcrown_v2/tower_refs.png`): the tower dark (`tower_dark_raw.png`) and the same picture
edited with the beacon burning (`tower_lit_raw.png`). `python tools/art/make_rootcrown_tower.py` cuts both from one box at one
scale (123x152, a state pair that lines up pixel for pixel), snapped to Totoy 36 without gold/red: `tower_dark.png`, `tower_lit.png`,
anchor in `tower_cut.json`, review `tower_review_3x.png` (beside the standing stones, the root-wall tree and the stone lantern).
`tools/art/make_rootcrown_v2_preview.py` now draws the tower in the v2 map (placeholder only if the cut-outs are missing) and adds
`docs/previews/rootcrown_v2/rootcrown_v2_tower_end.png` (one screen before and after the fight). Provenance and prompts:
`art/reference/rootcrown_v2/sources.json`. Not committed.

Owner on the tower end: "this looks off". Fixed in the preview: the Hollow Trial slab ring under the tower is gone (two slabs
stuck out at its sides like dark mats, three lay loose in front) and the map grew 48 px at the top (now 1024x720, the tower's feet at
(512,204) on a dirt forecourt) so the trees behind it show their crowns instead of trunk bottoms cut by the map edge. Before/after:
`docs/previews/rootcrown_v2/rootcrown_v2_tower_end_fix.png`. Found while checking: the game camera centres on the hero and stops
only at the map edge (`explore_scene._update_camera`), so a 152 px tower at the top edge is cut in every view a player can get and
off screen during the fight; `rootcrown_v2_tower_end.png` now shows those real views (hero beside it, in front, at the fight floor).
The same holds for a 130 px Colossus seen from the south (step 3). Open for the owner: keep the tower at the top and show it whole in
the story moments with a camera pan, or a shorter tower. Waiting on the owner before the map is built.

Owner next (2026-11-26): "the ground look plain on the tower part it has no depth, and details also other props on the side like
the stone and bush looks off it look like it just got put in there". Fixed in the preview, with existing art and the game's own
shadow rules only:
- the game's prop shadows are now drawn in every picture (the plain previews had none): each prop's moonlight cast shadow
  (`fx_shadow_*`, alpha 0.30) and contact shadow rows from `presentation/common/prop_art.json`, the actor ellipse for props without
  that data, as `presentation/common/props_layer.gd` draws them; the tower's own pair made by `make_rootcrown_tower.py` with the
  shadow makers of `tools/art/make_village_walls.py` (`tower_cast*.png`, rows in `tower_cut.json`). The Stag Glade, Root Hollow
  and the Hollow Trial get the same shadows in the comparison picture.
- depth in the ground: `tools/art/quilt_ground.py` takes an optional brightness wish (`shade`) and picks patches by their mean
  brightness too (the sources' grass runs from deep shade to sunlit; their dirt is flat). The map wishes light grass at the
  clearing's edge, darker deeper under the trees, darkest behind the tower and at the map's rim (`shade_map`).
- the tower grows out of a grass mound that frays onto the dirt, with roots running on into the ground, shed stones
  (`glade_rocks_small`, `forest_rocks`), ferns and mushrooms at its foot (placed from the tower, 99 props now).
- the stones, rocks, briars, flowers and loose roots at the clearing's edge each stand in a seat of grass (`SEATED`), with fern
  and bush tufts at their feet.
Pictures: `rootcrown_v2_tower_depth.png` (the flagged view, before and now), `rootcrown_v2_tower_end.png` (the real camera views),
`rootcrown_v2_compare.png`. The night light, glow, mist and vignette are still not in the pictures (only an in-game capture shows
them). Not committed.

**Owner approved the look (2026-11-26): "Yes, looks right".** Next: build v2 into the game in place of the first build
(`rootcrown_layered`, debug key Y), on the owner's go-ahead, then in-game captures with the night light before the playtest.
Still open: the tower stays 152 px tall at the top edge and is shown whole in the story moments by a camera pan (proposed), or
a shorter tower.

## Rootcrown v2: pictures for the owner (2026-11-09, Claude, nothing wired)

Owner: "We're redoing the Rootcrown map ... show me pictures before building anything." Three pictures in
`docs/previews/rootcrown_v2/` (made by `python tools/art/make_rootcrown_v2_preview.py`, about 20 s): `rootcrown_v2_compare.png`
(one 384x216 screen each of the Stag Glade, Root Hollow, the Hollow Trial and three spots of the new map, plain art for all),
`rootcrown_v2_map_2x.png` (the whole map) and `rootcrown_v2_size.png` (the sizes). Built only from the existing scenes' art:
the floor is stitched from the Root Hollow, Woodland Approach and Hollow Trial floor pixels by the new
`tools/art/quilt_ground.py` (texture by numbers: a dirt/grass label map, patches chosen by label and overlap, min-cut seams;
every pixel is copied, so the palette, grass, dirt and fringe are theirs); the slab ring under the tower is the trial's
`hollow_trial_altar_base`; all 81 props are existing forest props. Only the beacon tower is new art (a marked placeholder in the
pictures; its prompt waits on the owner). Size: map 1024x672 (first build 640x360), walkable clearing about 331k square px (old
arena 744x424 = 315k with pillars, first build about 69k), an open fight floor of 624x344 with no props in it (checked by the
script). The Colossus is drawn at about 130 px with a body radius of 46; the red reaches in the size picture assume the old reaches
x1.5 (step 3 sets them). No stone stair (no existing art for one): the climb is a path between two dark stone lanterns
(`forest_pedestal`, which could light with the beacon). The numbers and placements are in `docs/previews/rootcrown_v2/layout.json`.
Waiting on the owner's yes before anything is wired. Not committed.

## Rootcrown playtest: look and size rejected (2026-11-09, Claude)

Owner, after playing it with key Y: "i dont like the looks since it doesnt match our other scene and the stage is too small", then
asked for the notes to be written so the work can move to a new session. So step 2 of [[FINAL_SCENE_chapter1]] is open again: the
map needs a bigger stage and art that matches the other forest scenes. Mistakes: the floor and props were cut from a new Higgsfield
painting instead of being built from the existing scenes' art, and the open floor (264x120 inside a 456x192 plateau) is smaller than
the plan's own "about 300x180", far smaller than the old arena (800x480, 744x424 walkable) and barely a screen (the view is 384x216);
it was never checked against what a 3x Colossus needs. The in-game captures were not taken (the owner played it first). What stays
usable: the scene's registration and wiring, debug key Y, the glade entry `rootcrown_side`, the beacon state pair on `cleared_rootcrown`,
the tower's light sockets, the tests (their numbers change with the new layout) and `tools/art/make_rootcrown_art.py` (new inputs).
The redo proposal for the next session is in [[FINAL_SCENE_chapter1]] ("Redo after the playtest"); pictures first. Full harness
passed before the playtest (Python, import, core, 53 smokes). The Rootcrown work, first build included, is committed (owner: "Yes, commit"), with the art contact sheets regenerated (`preview_art.py`; it deletes the pages' `.import` files, restored from HEAD) and a clean Godot import.

## Rootcrown built as a scene (2026-11-09, Claude)

Owner: "Approve, build it" (the map pieces). The chapter's final map is in the game as `rootcrown_layered` (ROOTCROWN, 640x360),
reached only by debug key **Y** for now: the glade's root arch still leads to the old arena until the redesigned Colossus lives here,
so the story never reaches a map without its fight. `tools/art/make_rootcrown_art.py` converts the approved floor and props sheet
(floor `presentation/forest/rootcrown_layered_ground.png`; 14 props `art/src/rootcrown_*.txt` in `data/props/prop_defs_rootcrown.json`,
prop scenes `presentation/props/rootcrown_*.tscn`; the tower's dark and lit states share one canvas). Scene data
`data/scenes/rootcrown_layered_props.json` and its editable map `presentation/maps/rootcrown_layered.tscn` (round trip identical):
clockwise outline (plateau oval plus stair corridor), entry `glade_side` at the top of the stair, checkpoint `rootcrown_layered_stair`
on the landing, the stair's bottom edge exits to the glade's new entry `rootcrown_side` (516,36) under the arch, a 264x120 open fight
floor, the beacon prop dark until the story flag `cleared_rootcrown`, then lit (same place and body). Registered in `core/scene_defs.gd`
and `core/prop_scene.gd` (and the prop-scene generator, baker and Python test lists); night light at the Root Hollow strength with
per-light colours, light sockets for the tower (faint blue dark, big blue-white lit), fireflies, a look copied from Root Hollow, forest
ambience. 14 existing prop scenes got their light sockets regenerated (stale since the lighting commit). Tests: `tests/core/test_rootcrown.gd`
(5), the route and layered-progress tests extended; the full harness passed (Python tests, Godot import, core tests, 53 smokes). Capture script `presentation/review/rootcrown_v1/capture_rootcrown.gd`. Details:
[[FINAL_SCENE_chapter1]] ("The map as built"). Committed with the playtest notes.

## Rootcrown map pieces (2026-11-09, Claude, for the owner's approval)

Owner approved both concepts ("Approve both"). Made from the approved Rootcrown concept with Higgsfield (8 credits so far, 19.5 left):
`art/reference/rootcrown_v1/ground_raw.png` (the concept with every tall object removed: the plateau, the cliff edge, the stair, the
tower's flagstone platform) and `props_raw.png` (the tower dark and lit, 3 standing stones, 2 stone lanterns, 2 rubble piles, 3 root
clusters, 2 briar clumps on magenta). Review composite: `map_preview_2x.png` (floor at 640x360 in the palette, props cut with
`tools/art/extract_props.py` at 0.3 scale after a 1.35x brightness lift so the dark bricks survive the palette, Totoy for scale; no
night lighting). Draft layout `docs/previews/rootcrown_v1/layout.json` (its outline polygon still needs redoing). Not in the game.

## Final scene concept pictures (2026-11-04, Claude, for the owner's approval)

Owner: "Yes, generate them" (build step 1 of [[FINAL_SCENE_chapter1]]). Two pictures with Higgsfield nano_banana_2_1 (3 credits,
24.5 left), references from the game's own art: `art/reference/rootcrown_v1/colossus_concept_1.png` (the redesigned Colossus: the old
golem's square stone face and mossy head kept, a cracked chest with the blue song, blue cracks, root legs, boulder fists, Totoy at
about a third of its height) and `rootcrown_concept_1.png` (the hilltop: a ruined beacon tower crowned by roots, blue light in its
cracks, the stair between two stone lanterns, standing stones, roots and briars round an open floor). Provenance:
`art/reference/rootcrown_v1/sources.json`. Not imported; waiting on the owner's yes before the map and the pose sheets.

## Final scene plan v2: the owner's decisions (2026-11-03, Claude, plan only)

Owner: "lets go with the mossbound collosal we will just improve the design make it bigger, improve the effects, add more attacks
we will also make the new scene or map taht match our story", "the guardian is destryoed", the old arena "keep it for now", the
scene name and the second memory left to Claude. [[FINAL_SCENE_chapter1]] v2: the Colossus at about 3x (144 px frames, a 46 px
body), 3 phases, 11 attacks (the 6 kept plus Root Snare, Boulder Toss, Heartroot Grab, Briar Ring, Song Flare), fighting in the road
engine; the new map ROOTCROWN (the beacon hill whose roots crown the beacon); the death beat and a Stone Ward fragment; a proposed
second memory; a build order that starts with concept pictures; two picture prompts. Nothing built; not committed.

## Story drafts: the road to the Stag Glade and the final scene (2026-11-03, Claude, proposals only)

Owner: "why the story is only to the village then on other scene its all fighting", "write a proposal upto stag glade", then
"we will create the finals scene with a boss matching our story we will not use the arena that we have make a draft or plan on
this first then after we will fix the story line and nariation". Nothing is built.

- [[STORY_ROAD_chapter1]]: "follow the blue light" from Lanternfen to the Stag Glade: Totoy's own camp and note (Woodland Approach),
  a memory flash at the lanterns (Forest Route), a Waykeeper shrine that reads the key (Root Hollow), the trial's meaning, the
  Stag holding the forest beacon's song and Edda's binding (Stag Glade); draft lines, objectives, a build list, six questions.
- [[FINAL_SCENE_chapter1]]: a new final scene (Beacon Hill, name open) replacing the old arena: the Colossus as the guardian that holds
  the beacon's song and must let go; beats from the climb to the credits; options A (the Colossus moved into the road's fight engine,
  recommended: same HUD and menu, stat points count), B (a new boss), C (the Colossus in the old arena mode on a new map).
- **Order the owner set:** the final-scene plan first (waiting on A/B/C and four more questions), then the road story and narration.

## TAB menu redesign: HERO, GEAR, QUESTS (2026-11-03, Claude, done while Codex is out)

Owner: "fix the tab menu improve the layout, and design, make it consistent in layout and design, make sure every function is usefull and needed". Audit and mockups first (`presentation/review/menu_redesign/`: `0_menu_now.png` is the old menu; `build_mockup.gd` made the pictures), then the owner's changes ("make the waepon slot like the aspect slot only 1 slot then weapon name then information ... scroll down to find more", "make the item 2 slot but the other 1 is empty") and "Yes, build it". Full description: [[TAB_MENU]].

- **Three tabs, one layout:** content on the left, a detail card on the right that always describes the selection, one selection mark, Cinzel titles, Pixelify text, a footer of only the keys that work now. HERO (level, EXP, points, the three stats with "+", Respec; the card shows what the points give now and what one more adds), GEAR (one weapon socket with its numbers, sockets Z X C, item slots 1 and 2; ENTER opens a scrolling weapon or Aspect list inside the card), QUESTS (the chapter's done tasks and the current one; the card shows its reward and why the road is closed).
- **Removed:** the ASPECTS tab, Aspect tiles in ITEMS, 8 empty slots, the second description box, the floating picker, the boss fight's separate STATUS layout, unused description entries. Bugs fixed: the katana shown "IN YOUR HANDS" before Tovan gives it, "COOLDOWN 0 S", the boss fight's QUESTS pointing at the road, the fight HUD strip showing through the menu (`hud.gd` `menu_open` now hides it).
- **Files:** `presentation/arena/character_menu.gd` rewritten (1186 -> about 1040 lines); new editable scenes `presentation/ui/menu_hero.tscn`, `menu_gear.tscn`, `menu_card.tscn` with scripts, `menu_icons.gd`; `menu_shell` and `menu_quests` rebuilt; the old `menu_status`, `menu_aspects`, `menu_items`, `menu_arena_status`, `menu_description`, `menu_picker` deleted. The scenes were made once by `tools/godot/build_menu_scenes.gd` (running it again overwrites editor edits). `explore_scene.gd` and `arena.gd` no longer pass `colors` to the menu.
- **Tests:** `tests/smoke_character_menu.gd` rewritten for the new menu, `tests/smoke_progression.gd` (Edda's lesson opens on socket Z, owned-only list, herb count, finished quest list), `tests/capture_ui_kit.gd` and `tests/capture_ward_echo_sprint_game.gd` moved to the new API. Full harness: everything passed except two smokes that today's earlier village and lighting commits had broken, `smoke_layered_scenes` (34 -> 33 props without the gate, 5 -> 6 lit fixtures with the stone, no walk round the gate) and `smoke_marked_lamps` (the stones now share the village stone's glow); both updated and passing. After one last change (`explore_scene.gd` hands the menu the current quest step before it opens) the road smokes were re-run: progression, explore scenes, village tutorial, layered scenes all pass.
- **Pictures:** `presentation/review/menu_redesign/ingame_*.png` (`capture_ingame.gd` there; window only).
- **Open (owner's call):** both pixel fonts draw B like G ("TAB" reads "TAG"); the menu uses Cinzel for key names. The boss fight ignores stat points (`GameCore` applies only the weapon and Aspects); HERO says so there. Item slot 2 is shown empty while the core keeps it locked.

## Village lighting: stronger glow, lamp shadows, one stone look everywhere (2026-11-03, Claude, done while Codex is out)

Owner: "can we make the glow of the lamp and stone like this [a reference with a big warm lamp pool and a bright blue stone] also when we walk it cast a dynamic shadow?", then "make the shadow more natural it move too fast when i change direction ... when i move to the center of the light it should be smaller", "make all lamps and stone glow like that in all scene", "we cant see the runes", "why the glow is clump not spread", "its too bright" (the glade) and "make all glowing stone like in the village". Pictures first: presentation/review/village_mock/glow_*.png.

- **Lamp shadow:** `_lamp_shadow` in presentation/explore/explore_scene.gd throws a second shadow of each character from the nearest lamp or glow stone: away from the light, nothing right under it (smoothstep 2..38 px), fading to nothing at 2.2x the halo radius (the shadow pass cannot fade, so the length does), and the vector is eased per character (`LAMP_SHADOW_EASE` 0.12 a frame, `_lamp_shadows`, cleared in `enter_scene`). It runs in every exploration scene that has lights. `EnvironmentLight.actor_transform` got an optional projection argument; the shader got `lamp_shadow_alpha` (0.85, `EnvironmentLight.LAMP_SHADOW_ALPHA`) because the actor shadow pass only accepts fixed alphas.
- **Glow:** lamps, lanterns and the forge got larger halos and pools (about x1.8 halo, x2.4 pool). All stones, pedestals, shrines and lit altars now share the village stone's values: halo 100 / 1.25, pool 150 / 1.9, blue 0.36/0.64/1.0 with core 0.78/0.9/1.0. First tries (halo 35-78 with energy 1.35-2.4) washed the stone out so the rune vanished, and glowed as one hot spot; the wide soft halo fixed both.
- **Glade blow-out:** five overlapping stone pools were far too bright. The mixed-light sum in presentation/common/overhead_light.gdshader is now eased (`1.8 * (1 - exp(-sum / 1.8))`), a single light looks as before; the glade uses per-light colours (`glade_layered` in the `mixed_lights` list of environment_light.gd).
- **Tests:** core 576 and Python 94 passed. NOT run: the full smoke harness. NOT looked at: the forest, Root Hollow and trial room after the shared stone values, the eased turning while walking (stills only), fights with the lamp shadows on.
- **Mistakes:** the first lamp shadow was nearly invisible on the dark ground, and my first stone values blew the glade out; both found by captures.

## Village scene cleanup: no auto-walk, no knock, blue stone glow (2026-11-03, Claude, done while Codex is out)

Owner (first words): "I report visual errors, you fix functional bugs, and you show me a picture before changing how anything looks." Asked for: the rune gate moved up-left, walls and fences, a glowing stone, the knock on Edda's hut removed, "remove the hero auto walking when the game start in village". Of the old uncommitted village work the owner kept only the knock removal; then asked for generated wall/fence art (Higgsfield nano_banana_2_1, about 5 credits; sources in art/reference/village_wall_fence_v1/), saw it wired, disliked it ("just remove the wall and gate we dont use it anymore"), and left the objective text "Speak to Mira by the gate." as it is.

- **Removed:** the scripted arrival walk (`intro_arrival_ticks` setup in presentation/explore/explore_scene.gd; the controls card now opens on arrival); Edda's `edda_door` knock object; the gate, both walls and the fence from `data/scenes/village_layered_props.json` (arrival and checkpoint are back at (74,146)).
- **Kept, unused:** the wall and fence art, types and scenes (`village_wall`, `village_fence`: art/src, prop_defs, prop_art, shadow manifest, presentation/props, `tools/art/make_village_walls.py`, cut-outs from `tools/art/extract_props.py`). The gate type is also still there. Place them in the scene data to use them.
- **Stone glow:** the village standing stone has a blue light (`village_standing_stone` in presentation/common/local_lights.json, halo 35, energy 1.35, pool 48 / 0.7, colour 0.36/0.64/1.0). Cause of "not glowing": the village scene did not use per-light colours, so every light got the default warm colour; `village_layered` is now in the `mixed_lights` list in presentation/common/environment_light.gd. The lamp and forge looked unchanged in captures.
- **Tests:** deleted the gate-passage core test, dropped the "gate is placed" check, objects now 2 (chest, dummy), the intro smoke checks that the hero does not walk. Core 576 passed, Python 94 passed, `smoke_intro_cutscene` OK, real-input playthrough with no script errors. NOT run: the full smoke harness.
- **Captures:** presentation/review/village_mock/ (village_wired_v1/v2, village_no_gate, village_stone_glow_blue).
- **Mistakes:** a scratch playthrough of mine showed a boot icon, a dagger and dark capsules that the owner then fixed themselves; I never found what drew them. I also first generated the wall diagonally, which would not have lined up with the gate.
- **Not done:** the objective text still mentions the gate; the owner's own scene edits (intro, dialogue_box, explore_overlay, aspect_socket, scene_ribbon, welcome_card, result_panel, project.godot) were not touched or committed.

## Project skills for sessions (2026-11-03, Claude)

Owner: "install the game dev skill ... pick the skill that will be compatible and useful"; no catalog skill was found, and the web ones (godot-gdscript-patterns and others) were not read or installed. Instead three project skills were written in `.claude/skills/`, so every session in this repo has them:
- `totoy-art-pipeline`: validate, build, preview, Godot import, the file-lock and stale-texture gotchas, the prop checklist, the "show a picture first" rule, the image-generator accounts.
- `totoy-review-capture`: windowed captures, real-input playthrough, GIFs, finding which layer draws a visual bug.
- `totoy-session-close`: what to write into STATUS, INDEX, HANDOFF, commit only own hunks, push, no force, no trailers.
RTK (rtk-ai/rtk) was judged but not installed: a filter between the agent and the shell could hide an error line. Not done: reading and deciding on a Godot patterns skill.

## Debugging from the first scene: the white haze at the top (2026-11-02, Claude, done while Codex is out)

Owner: "lets start debugging starting to the first scene", then "whats this like the white" (a haze beside the objective bar).

- **The start runs clean.** presentation/review/playthrough/capture_start.gd plays it from the main scene with real input events in real time: the title, NEW GAME, the intro (each panel, then a skip), the village arrival, walking about, talking to Mira. It uses a throwaway save (user://playthrough_save.json), so the owner's save is untouched. The console shows no errors or warnings.
- **The haze.** Each weapon cut-in draws one "invisible" warm-up pass (alpha 0.01) when the scene loads, to load its textures and fonts. That pass was never cleared, so its title strings stayed on screen until the cut-in first played.
  - Four cut-ins (Black Form, Lightning Form, Reaper's Coil, Disintegration) stack dozens of these faint passes. Together they showed as a white haze across the top of the road and the fight.
  - Found by hiding the HUD's nodes one at a time on a frozen frame.
  - Fix: each cut-in redraws on the next frame, which clears the warm-up (presentation/arena/*_cutin.gd). Checked on the arrival frame: the haze is gone.
- **Tests:** Core 577 pass. Smokes: 53 of 56 pass headless; the other 3 need a window, as before.

## Hero effects in the staff's style, phase 4: the mobs' attacks (2026-11-02, Claude, done while Codex is out)

Owner: "Yes, start phase 4" (the mobs' attacks, not the golem). This ends the effects redo the owner asked for ("redo all effects, aspects, attacks of mobs and hero except the golem").

- **Frames.** tools/art/make_mob_fx_art.py redraws 35 chapter 1 frames with the staff's code, at the same names, counts, sizes and anchors. Flat dithered dust and specks become solid shaded puffs, clods, stones, leaves, glowing motes and rings:
  - the boar's crash and dust;
  - the leaf puff;
  - the moth trail;
  - the purify sparkle;
  - the stag's slam rubble;
  - the orb pop.
- **Kept art.** These keep their art:
  - The Warden's attached effects are pinned pixel for pixel to its reviewed reference (tests/test_warden_art.py).
  - The root spikes, the glowing orb and the stag's chant, horns and summon already read well.
- **Live layer.** presentation/explore/mob_fx_view.gd, owned by creature_effects.gd, takes the same bursts the creature effects emit and adds:
  - stones thrown up that bounce, and dust rings;
  - rings on the ground for the stag's slam and roar and the Warden's stagger and fall;
  - stone chips and sparks off the Warden's guard;
  - motes and sparks for chants, releases, heals and orb pops;
  - light for the road's lamps, and a shake for the heavy blows.
  - The Warden's fall now says it is the Warden's (warden_effects.gd), so it lands heavier than a boar's crash.
- **Review files:** the in-game GIFs are art/reference/mob_fx_v1/ingame/:
  - trial_waves: mosslings and boars;
  - warden: its blows and its fall;
  - stag: in its glade.
  - They were captured by presentation/review/hero_fx/capture_mobs.gd (window only; one scene per run, `-- --part=stag` for the glade). All frames are on art/reference/mob_fx_v1/frames.png.
- **Tests:**
  - Python 94 pass, the Warden art test included.
  - Core 577 pass. Smokes: 53 of 56 pass headless; the other 3 need a window (smoke_capture_hero, smoke_gemini_capture, smoke_hero_capture), as before.
- **Mistake, fixed:** writing the new layer, I first named it presentation/explore/mob_view.gd and overwrote the existing file of that name (the mobs' poses). It was committed and unchanged, so it is restored from git, and the new layer is mob_fx_view.gd.
- **Not done:** nobody has played phases 1 to 4.

## Hero effects in the staff's style, phase 3: the aspects (2026-11-02, Claude, done while Codex is out)

Owner: "Yes, start phase 3" (the aspects).

- **Frames.** tools/art/make_aspect_fx_art.py redraws 139 frames with the staff's code: the faint dotted outlines become solid glowing shapes, at the same names, counts, sizes and anchors.
  - Phantom Cut: start, end, marker, spark.
  - Echo Step: vanish and arrive columns, the shell, dust, the recall trail.
  - Spirit Lantern: its pool (idle, opening, pulse), motes, spark.
  - Sprint: start, end, speed lines, wind, dust.
  - Stone Ward: the shield (barrier, absorb, holding 1-3 blows), block, glowing cracks, the shockwave with stones.
- **Kept art.** The lantern itself, the stone slabs, the echo's silhouettes, the Phantom ghosts and arcs, the per-pose glow outlines and the three skill strikes keep their art.
- **Live layer.** presentation/common/aspect_view.gd adds motes, sparks, dust, rings and light for:
  - Spirit Lantern: the pool lights the road while it burns; motes and a flash at each pulse.
  - Phantom Cut: lilac motes and light while it runs; sparks where echoes land.
  - Echo Step: placing, the recall streak, fading.
  - Stone Ward: rising, blocking, and the release, which throws stones, dust and a big light.
  - Sprint: dust and wind while running.
  - Breaking Edge, Gale Cut and Moon Cleave: their particles.
- **Review files:** the in-game GIFs are art/reference/aspect_fx_v1/ingame/ (one per aspect), captured by presentation/review/hero_fx/capture_aspects.gd (window only). That capture refills Edge and opens Breaking Edge's parry window by hand. All frames are on art/reference/aspect_fx_v1/frames.png.
- **Tests:**
  - The aspects, road-aspects, Ward/Echo/Sprint and effects smokes pass.
  - Core 577 pass. Smokes: 53 of 56 pass headless; the other 3 need a window (smoke_capture_hero, smoke_gemini_capture, smoke_hero_capture), as before.
- **Not done:**
  - Next: phase 4, the mobs' attacks (not the golem).
  - Nobody has played it.

## Hero effects in the staff's style, phase 2: the weapon forms (2026-11-02, Claude, done while Codex is out)

Owner: "Yes, start phase 2" (the weapon skills and forms).

- **Frames.** tools/art/make_form_fx_art.py redraws 148 frames with the staff's code (tools/art/staff_fx.py), at the same names, counts, sizes and anchors:
  - Black Katana form: hollow black fire, swaying tongues with violet rims and a see-through core, so his dark silhouette still shows inside it.
  - Lightning Form: crackling arcs on him and at his feet, the afterimage, the blink flash, forked sparks, the cut in 8 directions, the chain tiles, the scorch and the sky strike.
  - Reaper's Coil: the spin crescent round him, the thrown scythe, chain links with a running glint, the hook's bite, the stagger burst, dizzy stars, dust, drag marks and speed lines.
- **Live layer.** presentation/common/form_view.gd adds:
  - Black Form: embers, dark wisps, a pulsing violet ring and a violet light; a burst of black fire when it starts, smoke when it ends.
  - Lightning Form: crackling sparks and a flickering light; sparks and motes along each blink; for the sky strike, sparks, shards, smoke, a ground ring and a big flash of light.
  - Reaper's Coil: sparks at the bite, dust, sparks on the dragged target, spin dust and a teal light.
  - It lights the road's lamps, and replaces the old pixel bursts.
- **The Black Form's slash** is now the hit-area crescent in black fire (swing_arc.gd), like the other blades. The detached side-view slash is no longer drawn.
- **Review files:** the in-game GIFs are art/reference/form_fx_v1/ingame/ (black_katana, dual_dagger, chain_scythe), captured by presentation/review/hero_fx/capture_forms.gd (window only). All frames are on art/reference/form_fx_v1/frames.png.
- **Tests:**
  - The buff, dagger and scythe smokes check the black crescent instead of the detached slash.
  - Core 577 pass. Smokes: 53 of 56 pass headless; the other 3 need a window (smoke_capture_hero, smoke_gemini_capture, smoke_hero_capture), as before.
- **Contact sheets:** 20 pages now. The 40 old trail frames are gone, so the 21st page is removed.
- **Not done:**
  - fx_black_slash, fx_chain_whip and fx_scythe_arc_* are no longer drawn and are left as they are.
  - Next: phase 3, the aspects; then phase 4, the mobs' attacks (not the golem).
  - Nobody has played it.

## Mobile blueprint (2026-11-02, Claude, a proposal while Codex is out)

Owner: "make a blueprint for how it is gonna look if we do a mobile".
- art/reference/mobile_v1/mobile_blueprint.png is made from the real game:
  - a phone-shaped capture, 20:9 with the expand aspect: 480 x 216 game px;
  - the desktop HUD captured alone over magenta and moved to the top.
- Touch controls in the HUD's style: a floating stick on the left; on the right, Attack (the weapon medallion) with Parry, Dash and the weapon skill on an inner ring and the Z/X/C aspect slots on an outer ring; items above the stick; pause top-right; a tap bubble for interact.
- Also on the sheet: sizes in mm, thumb zones and safe area, the 16:9 version and what it takes.
- Notes and open questions: docs/MOBILE_BLUEPRINT.md. Tools: tools/art/mobile_blueprint.py, presentation/review/mobile/capture_mobile_view.gd (window only).
- Nothing in the game changed. Not done: any touch input, export or device test.

## Hero effects in the staff's style, phase 1: hits, parries, dash and the basic slash (2026-11-02, Claude, done while Codex is out)

Owner: "I like the effects of the staff skill, can you redo all effects, aspects, attacks of mobs and hero except the golem".

Phase 1 is the hero's basic combat effects. Then, mid-phase, the owner asked:
- "change the attack that have a turn and sharp curve and make it just a crescent slash";
- "can you send me an attack sheet of the hero with its attack range";
- "check the basic attack range match effects on it".

Changes:
- **Frames.** tools/art/make_hero_fx_art.py redraws them with the staff's code (tools/art/staff_fx.py). Each family has one size and one anchor, and frames are never scaled in the game any more:
  - fx_hit: 32x32;
  - fx_counter: 48x48, gold;
  - fx_parry: 40x40, the gold diamond;
  - fx_flash: 24x24;
  - fx_dash: 48x24, anchored at the feet.
- **Live layer.** presentation/common/impact_view.gd adds sparks, dust, ground rings and light:
  - sparks thrown off each blow fall to the target's feet and bounce;
  - shards and motes on heavy blows;
  - dust at the target's feet;
  - a ring of light on the ground under finishers, counters and parries;
  - dust and wind for a dash;
  - lamps on the road;
  - sparks off the slash.
  - The particle system is shared with the staff, renamed from staff_particles.gd to presentation/common/fx_particles.gd.
- **The blades' basic slash is now the hit area itself.** presentation/common/swing_arc.gd draws a crescent whose outer edge is core/weapons.gd swing_reach around the hero's feet and whose ends are the swing's arc, turned to his facing (any direction).
  - It sweeps during the swing (odd swings down, even swings up) and fades in the recovery.
  - It replaces the pose-traced fx_weapon_path_* trails, which reached behind and above him where nothing is hit.
  - Those frames, weapon_paths.gd, weapon_path_glow.gd and its shader, fx_weapon.tres and the old trail smoke and capture are removed. See docs/WEAPON_PATHS.md.
- **Training post.** It no longer draws a second hit and parry picture over the shared one.

Review files:
- art/reference/hero_fx_v1/attack_ranges.png (tools/art/attack_range_sheet.py): every swing with its hit area from core/tuning.gd and the slash.
- art/reference/hero_fx_v1/ingame/*.gif: the real game against the Warden. These are the katana, dagger and scythe combos, a dash and real parries. Captured by presentation/review/hero_fx/capture_hero_fx.gd (window only); tools/art/hero_fx_capture_gif.py makes the GIFs.

Tests:
- tests/smoke_swing_arcs.gd is new: every blade, swing and facing, every pixel inside the hit area, both scenes.
- smoke_effects now looks for the hit's sparks in impact_view.
- Core 577 pass. Python 94 pass.
- Smokes: 53 of 56 pass headless; the other 3 need a window (smoke_capture_hero, smoke_gemini_capture, smoke_hero_capture), as before.

Not done:
- The other phases: the weapon forms and skills, the aspects, then the mobs' attacks (not the golem).
- Nobody has played it.

## Star Staff run back to 6 frames (2026-11-02, Claude, done while Codex is out)

Owner: "6 is enough". The 12-frame commit (6b9c6f73) is undone: every file it changed is back to the 6-frame run of 45f32861, and the files it added are removed (the in-between sheet, its frames, walk frames 7-12 and their overlays). They stay in the history if wanted later. The animation library, animation, aspects and variant atlas smokes pass. The game plays the staff run as 6 frames x 5 ticks, like the other weapons.

## Star Staff run: 12 frames (2026-11-02, Claude, done while Codex is out)

Owner: "try 12 frames".
- Six in-betweens were generated from the six in-game run frames: art/reference/staff_v1/Staff_Run_Inbetween.png (2 tries x 1.5 credits; job ids in sources.json).
  - The first try's in-betweens were near-copies and were not kept.
  - The second describes each pose: the front foot landing, the knee coming through, the push-off, then the same with the legs swapped.
- tools/art/import_staff_run.py cuts them like the run frames (the katana run's height and head-based anchor). make_staff_sprites.py interleaves them: totoy_staff_walk_right_1..12 = run 1, in-between 1, run 2, ... run 6, in-between 6.
- Timing: presentation/animations/totoy_staff.tres has the 12-frame walk at 3 and 2 ticks (30 a cycle, the same pace as the 6-frame runs). The generator sets this for the staff, and its old 6-frame resource was regenerated.
- The aspect tools take a per-set frame count (SET_COUNTS: the staff's walk has 12), so Phantom Cut's glow, Echo Step's shield and Sprint's aura cover all 12 frames.
- Preview: art/reference/staff_v1/preview/staff_run_cycle.gif (6 frames before vs 12 now, at game pace). The animation library, animation, aspects, character menu and variant atlas smokes pass. Not watched in the game window.

## Star Staff run cycle from image generation (2026-11-02, Claude, done while Codex is out)

Owner: a 12-frame run sheet "as reference for more smooth animation", then "generate frames instead" (the sheet never reached a file).
- art/reference/staff_v1/Staff_Run.png (Nano Banana 2.1, 2 tries x 1.5 credits; job ids in sources.json).
  - The first try mixed standing poses and copies of its reference, so it was not kept.
  - The second used the staff idle frame (the design) and the katana run cycle (the motion) as references. Its top row is the katana run's six poses with the staff held low, the crescent leading. Its bottom row of in-betweens stands more upright, which would make the lean wobble, so it is cut but not used.
- tools/art/import_staff_run.py cuts it to game scale as tall as the katana run (31 px), with the anchor on the row's ground line and 7 px behind the head like the katana run, so the body does not jitter.
- totoy_staff_walk_right_1..6 are now that cycle: the legs alternate, it leans forward, and the staff stays in hand. This replaces the warped single pose. The aspect overlays were regenerated for the new frames.
- Preview: art/reference/staff_v1/preview/staff_run_cycle.gif (beside the katana run). Animation, aspects, animation library, character menu and variant atlas smokes pass.

## Star Staff wired into the game (2026-11-01, Claude, done while Codex is out)

Owner: "yes I like what you did, wire them".
- Core (commit 9ed14356): the Star Staff (`star_staff`) is the fourth weapon. See docs/architecture.md "Star Staff / Disintegration".
  - The cast bursts at range: it snaps onto the nearest enemy in the aim cone within 96 px. Two Arcane Bursts, then the bigger Great Burst.
  - The dash is a 45 px blink.
  - Right click is Disintegration: the circle under the target follows it until 18 ticks before the impact. The hero is rooted and invulnerable while he calls. The meteor lands 78 ticks after the press and hits everything in the 58 px circle.
  - It works against the boss, mobs and the training post. Tests: tests/core/test_star_staff.gd. The blade-cycle tests now cycle the three blades.
- Art: tools/art/make_staff_sprites.py writes art/src totoy_staff_* (62 hero frames from the 8 key poses: breathing idle, stepping walk, the cast poses, three Disintegration cast frames) and fx_staff_* (110 effect frames drawn by tools/art/staff_fx.py, the same code as the approved previews), plus the weapon medallion and the Disintegration slot icon.
- Presentation:
  - presentation/common/staff_view.gd draws the casts, the blink and Disintegration from the core's events and the hero's snapshot. Ground effects draw under the characters, the rest over them.
  - presentation/common/staff_particles.gd is a port of the preview's particles.
  - Both are wired through hero_fx.gd into the road and the fight.
  - On the road, Disintegration darkens the scene (a floor overlay and a dimmer ambient), and its circle, meteor, blast and crater are moving lamps for the lighting shader.
  - The cut-in: presentation/arena/disintegration_cutin.gd, a sibling of the Reaper's Coil one, uses the json's one pose scale.
  - The character menu and the HUD know the staff (names, descriptions with the real numbers, medallion, slot icon).
- Aspects with the staff (owner: "with Phantom Edge the sword is still the next attack, not a staff attack"):
  - Phantom Cut's echo used to fall back to the katana's ghost and arc. With the staff it is now a lilac phantom burst on the target.
  - The aspect tools now also make the staff's per-frame overlays (Phantom Cut glow, Echo Step shield, Sprint aura and afterimages) and its Stone Ward poses. Existing overlays are unchanged.
  - The blade-only smoke tests skip the staff or cycle the three blades. The aspects smoke checks the phantom burst.
- The run leans forward (owner: "I want him leaning forward"): the staff's walk frames go through the katana hero's lean warp (tools/art/make_hero_lean_sheet.py) at 16 degrees, with the staff as its own layer moved rigidly with the hand. It uses the stride pose with a bouncing stride, since only key poses exist. Before/after: art/reference/staff_v1/preview/staff_run_lean.gif.
- Editable in Godot: presentation/animations/totoy_staff.tres and presentation/animations/effects/fx_staff.tres (the generator now knows the staff set).
- In-game capture: presentation/review/staff/capture_staff.gd (window only) plays the Hollow Trial against the Warden with the staff and Phantom Cut. tools/art/staff_capture_gif.py makes art/reference/staff_v1/ingame/*.gif from the frames.
- Not done:
  - The hero only has the key poses (proper animation sheets are the next art step).
  - The fight scene does not darken for Disintegration (the road does).
  - Nobody has played it: every number is a first guess.
- Mistake: six art/src/fx_warden2_* files (lash_crack_3/5/6, ring_2/4/5) had small uncommitted edits that were not mine. My clean-build script swapped them to the committed version and a Windows file lock broke the restore, so those edits were lost. The committed versions are intact. If those edits were wanted, they need redoing.

## Staff effects redrawn with particles, the ultimate after the owner's reference, cut-in layout (2026-11-01, Claude, done while Codex is out)

Owner feedback on the first previews:
- the basic attack's frames were inconsistent and cut off, and the finisher's circle sat on top of the mob;
- the ultimate looked small and unnatural;
- nothing had particles;
- the cut-in was not aligned or organised.

Then a reference sheet for the ultimate: a teal rune circle with rocks lifting, a flaming meteor falling straight down, a fire and rock explosion, smoke, a cracked crater.

- tools/art/staff_fx.py draws every staff effect in code at game scale (Totoy 36, hard alpha). Each has a fixed size and a ground anchor.
  - Effects: cast flash, bolt, Arcane Burst, ground rings, light pillar, the rune circle (ground and air parts), the meteor, the fire ring, the explosion (12 frames), the crater with cooling cracks.
  - A particle system on the ground plane (x, ground y, height): sparks, motes, embers, bouncing rocks, crystal shards, smoke, dust, wisps, sparkles, and the blink's streaks and re-forming motes.
- Layers:
  - Ground effects (circles, rings, crater) draw under the characters.
  - Rocks, shards, dust and smoke sort in depth with the characters.
  - Fire, bursts and sparks draw over them.
- Colours: the meteor's fire uses gold and red, since AGENTS.md allows them for hit effects. The circle stays teal, so it never reads as an enemy's red warning.
- tools/art/preview_staff.py writes staff_attack.gif, staff_blink.gif and staff_ultimate.gif to art/reference/staff_v1/preview/. staff_ultimate.gif replaces staff_disintegration.gif, which is removed.
  - The previews add touches the game's presentation can do too: light from the fire and magic on the ground, the scene darkening while the ultimate is cast, camera shake, a hit flash, and the Hollow Trial scene look (glow, grade, vignette).
- Cut-in:
  - One scale for all poses, so the hero keeps his size and stays inside the banner.
  - The burst pose is now the cast (pose 3).
  - The backdrop strike is the meteor ultimate, drawn at x4 with the same code: it appears during the call, crashes on the cut, then the blast and smoke over the crater. The meteor breaks out over the banner's edge.
- Not in the game and not checked in Godot. The hero still has only the 8 key poses.

## Staff cut-in in the shared format and preview GIFs (2026-11-01, Claude, done while Codex is out)

Owner: "why the cutout doesn't look like what we have on the other weapon", and a GIF to see the animation.
- Why it differed: the first cut-in was a painted 3-panel illustration from the image generator. The other weapons use the shared format: the in-game pixel poses scaled x12 with a coloured rim, a slanted banner, a backdrop strike, flashes and the title.
- tools/art/import_staff_concept.py cuts the concept sheets to game scale (review only, nothing in art/src). Output goes to art/reference/staff_v1/imported/ (PNG frames, anchors in imported.json, a 6x contact sheet).
  - The hero is 35 px tall like hero2. The crystal's magenta centre is filled with cream, the circle is squashed to a 2:1 ground ellipse, and the scorch keeps one patch.
- tools/art/export_staff_cutin.py writes presentation/cutin/staff_* in the shared format (copied from Reaper's Coil).
  - Poses: concept pose 5 (plant the staff), 8 (call the star), 4 (swing down).
  - Colours: sapphire rim, star motes, a magic circle turning in the aura.
  - Strike: a falling star crashing into a ground circle, then a pillar of light and embers.
  - Title "DISINTEGRATION", subtitle "MARK - CALL - STARFALL". The banner leaves to the right.
  - Not wired into the game.
- tools/art/preview_staff.py writes art/reference/staff_v1/preview/staff_{attack,blink,disintegration}.gif: the hero, the Warden as the target and the Hollow Trial floor, at game scale, 4x.
  - The hero only has the 8 key poses, so his moves swap poses. Full animation sheets come after approval.
- Not verified in Godot (nothing loads these yet). No game code changed.

## Mage staff concept art v1 (2026-11-01, Claude, done while Codex is out)

Owner: a new weapon, a mage staff.
- The design so far: the dash is a short blink (teleport). The basic attack is a ranged small explosion. The right click is Disintegration: a circle under the target, then a falling object strikes it.
- Owner asked for the art from an image generator, so I made concept sheets with the Higgsfield MCP (Nano Banana 2.1; GPT Image 2.5 needs a paid plan), using the hero's in-game frames and the portrait as references. 9 sheets, 13.5 of 50 free credits.
- Sheets in art/reference/staff_v1/ (sources.json has the job ids; staff_concept_v1.png shows all of them):
  - the staff with its weapon, Disintegration and Blink icons;
  - the hero with the staff in 8 key poses;
  - the Arcane Burst (6 frames) and the Great Burst finisher (6);
  - the blink depart and arrive (8);
  - the Disintegration target circle (8) and falling star with impact (8);
  - the starburnt ground (4);
  - a 3-panel cut-in.
- Colour language: sapphire and pale blue with cream starlight, no red or gold, since those mean enemy warnings. So the falling object is a falling star, not a fiery meteor.
- Not imported and not in the game. Waiting on the owner's approval and design answers (circle fixed or following the target, the name, numbers).
- Known flaws:
  - the starburnt ground came out as two stacked patches;
  - the crystal centre in the pose sheet is magenta (it will key out, so fill it at import);
  - the target circle is drawn round, not as a ground ellipse (squash at import);
  - the pose sheet is 8 key poses, not full animations yet.

## Wind sway removed (2026-11-01, Claude, done while Codex is out)

Owner: "I don't like the sway, remove it". The plant wind sway is gone: its code in explore_scene.gd, the "Wind in the plants" group of scene_look.gd and its section in docs/ANIMATION_EDITING.md, and the forest wind clip. Glow, colour grade, vignette and ground mist stay. Explore smokes, the resource test and both trial checks pass.

## Scene look shaders: glow, colour grade, vignette, ground mist, wind (2026-11-01, Claude, done while Codex is out)

Owner: "add shaders so the scene looks good"; chose all four looks for every explore scene.
- presentation/effects/scene_look.gd: one look per scene in presentation/effects/looks/<scene>.tres, edited in the Inspector (grade, vignette, glow, mist, wind; each switchable). Starting tunes are in tools/godot/generate_sprite_frames.gd LOOKS, written when missing.
- Screen look: presentation/effects/scene_post.gdshader on a CanvasLayer (1) between the world and the HUD; the HUD moved to layer 2. It does the glow on bright pixels (three rings of taps), the grade and the vignette.
- Ground mist: a new pass of overhead_light.gdshader (a rect drawn with alpha 0.985 after the floor, before warnings, props and actors). Drifting noise on the pixel grid, stepped and dithered alpha capped at half, moonlit, thicker near the floor outline (an edge mask built from the scene outline).
- Wind: plant props (bush, fern, flowers, thorns, tree; not mushrooms or the root wall) lean by whole pixels from their base. Shear around the feet, on the game clock, own phase per plant.
- First tune was too foggy; dimmed and made patchier after looking at captures.
- Core 568, both trial checks pass; 52 of 55 smokes pass, the other 3 are the capture smokes that need a window.
- Captures: presentation/review/scene_look/ (before/after for six scenes; forest GIF for wind and mist).
- Look is the owner's call.

## The rest editable: effect timing, particles, code-drawn shapes (2026-11-01, Claude, done while Codex is out)

Owner: "add everything" (make the rest editable). Guide: docs/ANIMATION_EDITING.md.
- 32 more effects that worked out their frame from their age at a steady pace now read their timing from their resource (AnimLib.effect_at / effect_length): parry, hit, counter, dash, auras, boss impacts, lantern and pool idles, Phantom marker, echo anchor, ward barrier, sprint lines, dust and wind, moth trail, orb and pop, Thornback horn glows, the Warden's spores, dust, arrival and death flash, and its Gemini guard hit, guard break, footstep, ring charge and lash roots.
- Their starting values are the code's pace: the generator moved the untouched placeholder animations onto it (21 families); 32 sequences checked identical tick by tick, lengths too.
- Still on the code's pace: effects timed to a strike, and sequences played at a second pace (listed in the guide).
- Particles: 16 burst kinds as resources (presentation/effects/particles/<kind>.tres, particle_kind.gd and particle_layer.gd), read by creature_particles.gd (DEFAULT_LAYERS is the fallback). Checked identical: 4125 sampled points.
- Code-drawn shapes: presentation/effects/fx_settings.tres (fx_settings.gd), with the Warden's shadow, foot shadow, footfall points, print and scar lives and lash clumps, the Thornback's slam timings, cracks, rim, heal and mist rates, and the burst cap. Same defaults as before.
- smoke_anim_library covers particles and settings.
- Core 568 and both trial checks pass; 52 of 55 smokes pass, the other 3 are the capture smokes that need a window.

## Every animated effect editable in Godot (2026-11-01, Claude, done while Codex is out)

Owner: "yes, effects next". 31 effect-family SpriteFrames in presentation/animations/effects/ (fx_lantern, fx_ward, fx_warden2, fx_stag, fx_lightning, ...; 193 animated sequences; the hero-frame overlays follow the hero's own frames and are left out), made by the same generator.
- Frame order, every effect: AnimLib.remap rewrites the frame table where arena.gd and explore_scene.gd load it, so an effect asking for frame n gets the owner's frame n. No call site changed. Default: identical table (3589 entries checked).
- Timing for the 30 effects on per-frame tick lists: the lists in aspect_effects.gd, lightning_effects.gd, scythe_effects.gd and ward_echo_sprint_effects.gd are now `static var` read from the resources (AnimLib.durations). Durations change the frames and the effect's life; added frames play. Default: identical values.
- The other effects keep the code's pace (order editable).
- Checked with a scratch edit that swapped two frames and doubled one duration; the game read both; restored after.
- Test smoke_anim_library now covers all 48 resources. Core 568 and both trial checks pass; 52 of 55 smokes pass, the other 3 are the capture smokes that need a window.
- Galleries play effects from the resources. Guide: docs/ANIMATION_EDITING.md "Effects".

## Every character animation editable in Godot, frames repaintable (2026-11-01, Claude, done while Codex is out)

Owner: "make all of it editable". Guide: docs/ANIMATION_EDITING.md.
- 17 SpriteFrames resources in presentation/animations/ (the four hero weapon sets, the unarmed hero, the arena golem, Warden, Thornback, boar, mossling, glowmoth, six NPCs; 137 animations), made by tools/godot/generate_sprite_frames.gd from the built PNGs, with starting speeds from the game's own tables. The generator keeps the owner's edits and only adds new animations.
- The game plays from them through presentation/common/anim_library.gd (arena animation.gd and arena.gd, explore mob_view.gd, the unarmed hero and NPC idles in explore_scene.gd): frame order everywhere, timing for free-running poses. Combat-paced poses keep the core's pace. A mob state that plays a pose at its own pace keeps it. Without a resource, the old tables apply.
- Checked: the defaults reproduce the old frame choice tick for tick (hero, golem, unarmed, NPC idles; 7800 mob-state checks).
- Pixel overrides: art/overrides/<frame>.png replaces that frame in every build_art.py (snapped to Totoy 36, hard alpha; unknown names reported). Tested by painting and restoring a Warden frame.
- Both galleries play from the resources.
- New test: tests/smoke_anim_library.gd.
- Core 568, Python 94, 52 of 55 smokes pass; the other 3 are the capture smokes that need a window.
- Effects (hero skills, creature and Warden effects) are not in this: next step.

## All-animations gallery scene (2026-11-01, Claude, done while Codex is out)

Owner: "make a scene for all" animations. presentation/library/animation_gallery.tscn (a @tool scene) plays every animated sequence of the built atlas in the Godot editor: 643 animations in 50 sets (characters, mobs, props, then the fx_* effects), each looping in its own labelled cell, frames placed on their anchors. Inspector: filter (comma-separated words, e.g. "hero2" or "stag_, fx_warden2"), ticks_per_frame (one speed for all; the game times each animation in code), playing, speed, facing_left, include_stills, row_width, show_labels, reload (after build_art.py). Game timings per animation are only in the Warden gallery (warden_gallery.tscn). Capture: presentation/review/warden_v2/animation_gallery.png. Still to do from docs/GODOT_EDITABLE_PLAN.md: SpriteFrames resources and effect scenes that can be edited, not only watched.

## Runebound Warden gallery scene (2026-11-01, Claude, done while Codex is out)

Owner: see every Warden animation and effect in the Godot editor. presentation/library/warden_gallery.tscn (a @tool scene) plays in the 2D view without running the game:
- the 14 body animations at game timings;
- four attack loops (Cleave pointing right and turned down-left, Lash, Spore Ring): the wind-up with its hit area outlined, the strike effect at the real hit size, the torn ground;
- the effect frames (ring charge, guard hit, guard break, footstep, death);
- every particle burst kind.
It draws through the game's own code (warden_effects.gd, creature_particles.gd) and the built atlas, so it shows exactly what the game shows. Inspector: playing, speed, facing_left, show_labels. Also: the Cleave slash frames are now cut at the Warden's feet (tools/art/import_warden_fx.py), so Gemini's trailing streaks no longer sweep behind the body. Smokes, trial checks, scene audit pass; capture presentation/review/warden_v2/warden_gallery.png. First piece of the library scene in docs/GODOT_EDITABLE_PLAN.md step 6; steps 3-4 (SpriteFrames and effect scenes for everything) are still to do.

## Creature particles drawn as pixel art (2026-10-31, Claude, done while Codex is out)

Owner: "improve the particles, leaves and dust" (done in code, not by an image generator). presentation/explore/creature_particles.gd draws every particle as a small pixel-art shape shaded with the neighbouring steps of its own palette ramp:
- dust and smoke: lumpy cloud puffs (side lobes, two bumps on top, a darker underside, a lit top) that break into wisps late in life; warm dust colours instead of the pale stone that read blue-grey at night;
- leaves: 4 x 4 leaves that tumble through four turns, with a dark rim so green leaves show on grass;
- grit and clods: irregular, by size;
- sparks: twinkle (dot, cross, star);
- heal motes: pulse;
- new: grass blades flicked up by the slam, the Warden's stagger and the roots.
The motion (positions, lives, deterministic bursts) is unchanged. Smokes, both trial checks pass; comparison in presentation/review/warden_v2/particles_compare.png. Look is the owner's call.

## Runebound Warden attack effects from Gemini (2026-10-31, Claude, done while Codex is out)

The owner had Gemini draw the Warden's attack effects from a prompt with the real hit sizes. tools/art/import_warden_fx.py imports the 8 sheets (art/reference/warden_fx_gemini/*.jpg): it finds the cells, keys out the magenta and the pink glow, snaps to Totoy 36 (gold only on the Cleave, red only on the dodge attacks), scales each sheet to its hit size and anchors each frame where it attaches. Result: 44 frames fx_warden2_* (contact sheet beside the sources). In game (presentation/explore/warden_effects.gd):
- Cleave slash: its rim sits on the 58 px cone edge, turned to the attack direction.
- Lash: the crack grows along the line during the windup, then five root clumps erupt one after another along the 150 px line.
- Ring: its edge sits on the 48 px radius.
- Ring charge, guard hit and guard break: drawn at the chest stone.
- Footstep: dust at each footfall.
Combat effects use the lighting shader's emissive pass so gold and red keep their colour at night. The code-drawn slash, roots and shock band are gone; torn-ground scars and footprints stay. Turned frames (the slash and crack at angles other than left or right) show stepped pixels; the fallback is 8 pre-turned directions. Core 568, smokes, both trial checks and the scene audit pass. Comparison: presentation/review/warden_v2/fx_gemini_compare.png. Look is the owner's call.

## Runebound Warden drawn 1.5x smaller (2026-10-31, Claude, done while Codex is out)

Owner: "too big, scale it down by 1.5x". tools/art/rig_warden_v2.py still poses the detailed design at its own size, then shrinks each frame by 1.5 (Scale2x, then a majority vote per 3x3 block, so outlines survive): 79 px tall (was 118), feet exact. The 75 effect frames are redrawn at 2.5/1.5 (tools/art/redraw_warden_2p5.py). Shadow, foot shadows, footprints, footfall offsets, rune lamp and halo, HP bar height (86) and draw height (81) scaled to match. Core: radius 18 -> 12, hold 34 -> 28, so the Cleave cone (reach + radius) shrinks with the arm. Core 568, Python Warden art test, smokes, both trial checks and the scene audit pass. Comparison: presentation/review/warden_v2/scale_compare.png. Feel is the owner's call.

## Hollow Trial rim props re-placed and the floor cleaned (2026-10-31, Claude, done while Codex is out)

From the owner's playtest ("props are not placed properly, don't align, don't match"). The eight rune rocks were spaced evenly across the upper half only, some pushed into the canopy, with none in the lower half. They now stand just inside the floor's edge all round the clearing: the top arc, the lower left and the lower right, clear of the big trees that own the left and right middle. The bushes, ferns and roots are grouped beside the rocks instead of standing alone. Moved in the editable scene (presentation/maps/hollow_trial_layered.tscn) and baked to data/scenes/hollow_trial_layered_props.json; trees, altar, chest and entry roots unchanged. The floor painting had six pasted slab pieces and two square moss patches; they are painted out by cloning nearby dirt (runtime ground and its native copy). Codex's audit pins are updated (APPROVAL.json notes the edit, not owner-approved yet). Core 568, map round trips, check_scene, check_gameplay, audit_scene and the smokes pass; captures in presentation/review/warden_v2/rim_props_*.png. Look is the owner's call.

## Runebound Warden playtest fixes and the altar's slabs (2026-10-31, Claude, done while Codex is out)

From the owner's playtest. Warden (tools/art/rig_warden_v2.py): bigger motion everywhere: a stomping walk (legs swing from the hips, the body drops on each footfall, arms and head counter-swing), a breathing idle, wind-ups that lean back and strikes that lunge. The gaps between roots where the floor showed through are filled with dark crevice colour, and the feet are one shade darker where they touch the ground. Presentation: a wide contact shadow plus darker foot shadows; footfalls kick dust and leave prints. Each attack is drawn at its real hit size from the core telegraph: the Cleave as gold slash lines across the cone, the Lash as roots erupting along the line, the Ring as a shock band out to its edge, then torn ground after each strike. New particles for guard-hit chips, stagger and death dust. The old chest sprites sized for the 48x48 design are dropped (the shader rune lamp lights the chest). Cleave reach is unchanged (46); the first strike frame now swings down through the cone instead of reaching past it. Altar: owner turned down a full stone platform, so worn slabs and grass at the altar's foot instead (SpriteCook, 6 credits, 1 left; tools/art/make_trial_altar_base.py snaps it to Totoy 36 and strips the generated dirt under it). It follows the altar placement and also shows in the editable map view. Core 568, Python 94, smokes and both trial checks pass; captures in presentation/review/warden_v2/. Not done: lining up the rim props (rocks, bushes, trees). Feel is the owner's call.

## Runebound Warden: new detailed art (2026-10-31, Claude, done while Codex is out)

Owner asked for new detailed art at native size. SpriteCook generated a detailed design from the old one (gpt-image-2 low, 2 variations, 4 credits, 7 left; manifest art/reference/warden_v2_detailed/spritecook-assets.json); variation B (103x118) snapped to Totoy 36 and approved at native size. tools/art/rig_warden_v2.py cuts it into parts (head, far arm, near arm with blade, legs, torso) and poses all 60 body frames with sharp pixel-art rotations, rune lit/bright/dark per state, a crumbling death, and writes warden_attachments.json (chest, blade hook). Effects stay redrawn at 2.5x (redraw tool now effects only). HP bar and height raised. Atlas 2048x4430. Validate/build/preview, import, core 568, Python, every headless smoke pass; captures in presentation/review/warden/v2_detailed/. Collision radius unchanged (11), so the hero can stand visually inside the bigger body. Look and feel are the owner's call.

## Runebound Warden redrawn natively at 2.5x (2026-10-31, Claude, done while Codex is out)

Owner asked to replace the uneven nearest-neighbour 2.5x stretch. tools/art/redraw_warden_2p5.py redraws all 135 Warden frames (60 body, 75 effects) from the 48x48 design (warden_cleave_range_v4) with an EPX pixel-art upscale (AdvMAME3x + Scale2x) and a majority vote down to exactly 2.5x: one pixel size everywhere, palette-only, hard alpha, same feet and same in-game size. Effects are no longer stretched at draw time (warden_effects.gd). Atlas widened to 2048 (now 2048x4246, was 1024x8136). tests/test_warden_art.py checks every frame against the redraw. Validate/build/preview, import, core 568, Python, every headless smoke pass; real captures in presentation/review/warden/redraw_2p5/. The Warden reads very dark under the glade's night light (owner's call). Look not judged.

## Hollow Trial review fixes (2026-10-31, Claude, done while Codex is out)

Fixed the cross-review findings in Codex's Hollow Trial presentation: altar ring, pulses and progress marks follow the altar's placement; the ring is now a broken course of worn flagstones in ground colours (no longer looks like an indicator); a wide rune-light pool from the altar lifts the fight floor (about 13 percent brighter at the centre; far-edge mobs still dark); hint needs an armed hero; anchor override removed; arrival pulses only for trial mobs. The blocky shape near the top edge is the Warden drawn at a non-integer 2.5x scale, not a trial bug: left for the owner. Core 568, Python, all headless smokes and Codex's two trial checks pass; captures redone. docs/CROSS_REVIEW_hollow_trial.md.

## Hollow Trial props registered (2026-10-31, Claude)

Codex's 22 props are in data/props/prop_defs_hollow_trial.json and placed in the room (chest on top of the altar, not solid; the altar holds the body). Walkable outline traced from Codex's floor painting. Tests: altar, spawn points and way out reachable, fight floor open apart from the altar, entry roots seal and open (test_hollow_trial.gd, 14). Core 568 pass, Python pass. smoke_profile and smoke_variant_atlases fail on Codex's uncommitted atlas rebuild (art/build), not on this change. Codex: re-canvas the chest to sit on the altar, merge the light sockets, the owner's review list (docs/CODEX_TASK_hollow_trial.md).

## Hollow Trial core (2026-10-31, Claude)

The trial room exists in the core: hollow_trial_layered (512x352, dead end behind Root Hollow's upper-left exit, which now leads here instead of the village), core/trial.gd (E at the altar seals the entry, three warned waves of Mossling, Boar and Warden with up to four attackers, win sets cleared_hollow_trial and lights the altar, the chest pays once, falling resets the try), managed encounters in core/mob_field.gd, prop state trial:sealed, ExploreSnapshot.trial and trial_* events (docs/architecture.md "Trial rooms"). Stand-in props until Codex's art; no ground painting yet (pending in the tests). Chest reward is a 3-herb placeholder until the owner picks the Aspect. Tests: test_hollow_trial.gd (10), core 564 pass, Python and the map round trip pass, 50 of 54 smokes headless (3 need a window). Not play-tested; numbers are first guesses.

## Warden 2.5x presentation integrated (2026-10-31, Codex)

Owner authorized continuation through sources, shared mob rendering, FX/telegraphs, sounds, tests and captures. Installed60 enlarged bodies and75 attached FX (135 exact atlas/feet parity checks), dynamic core-geometry ground effects, guarded/exposed glow and recoil policy,13 credited recorded foley remixes with separate two-voice cap. Atlas1024x8086; validate/build/standard18-page contact sheet PASS after trimming/replacing frozen ground textures; no tooling changes. Focused Warden/art/audio/creature checks and real OpenGL test-encounter captures PASS, including core parry/exposure and all three attacks/both facings. Harness Python/import and52 smokes PASS; initial90s core timeout resolved by standalone standard300s rerun:554 tests,0 failed,exit0. Focused9 Warden core tests also PASS. Original harness invocation retains its timeout failure; combined constituent-suite verification is green. Claude review authorized but blocked by expired OAuth; no cross-review PASS claimed. Details [[WARDEN_INTEGRATION]] and presentation/review/warden/README.md. Preserve existing dirty work; no core/data edits or main merge. Human appearance/sound/feel judgement pending; trial map/waves/rewards separate.

## Codex session handoff: Warden full-range Cleave preview (2026-10-31)

New-session starting point: `docs/CODEX_NEXT_SESSION_warden.md` (deleted on 2026-11-26; its facts are in [[WARDEN_INTEGRATION]]). Work branch agent/codex/progression; never merge to main. Current Warden review package is art/reference/warden_cleave_range_v4/: 60 body frames, 120 compact FX frames, 11 GIFs. Owner asked for all animations/FX, requested Astra polish, found attacks too faint, then found Cleave range mismatch. V3 improves contrast; V4 retains the attached blade trace and adds a separate active-only sweep covering the full core cone (reach46 + radius11 =57, half-angle0.9). Original body, warning geometry and timings preserved; exact-cone/alpha/palette/anchor/GIF/dark-exposure audit PASS. Project validator checked191 PNGs. No Warden runtime import/wiring, engine playtest, audio or new full harness run; latest look approval remains pending. Do not use the older V1/V2/V3 Cleave as the final review. Core Warden interface already exists; preserve Claude's completed Thornback/Glowmoth/projectile/particle/glow updates. Handoff records commits, rebuild/check commands, approval boundary and dirty-worktree cautions.

## Thornback effects finished and the Glowmoth orb (2026-10-31, Claude, owner-approved crossing of the split)

Fixed the flat-line slam warning (snapshot lacked the cone angle), made the Glowmoth orb a real projectile (core, events, snapshot, 8 tests), and finished the creature effects: slam shock, cracks and rubble reach the real 145 px edge, visible healing links and heal pulses, orb, trail and pop, moth reveal, readable moth bars, chant release frames. Core 554 pass, 51 of 54 smokes pass headless (3 need a window). Details: docs/CROSS_REVIEW_thornback_v3.md (Follow-up). Captures: docs/previews/thornback_v3_real/ (not committed). Look and feel are the owner's call.

## Thornback balance v3 core mechanics and cross-review (2026-10-31, Claude)

Slam reach 125, charge 6.6 px/tick over 24 ticks, eight root bursts (eight telegraphs, deterministic valid sites, an escape rule), the chant that calls exactly five Glowmoths, and the 2 percent per second summon regeneration (per Stag, never per moth) are in the core, with new events mob_summon_started, mob_summoned, mob_healed and mob view fields summoner_id, regen_active, live_summons, cast_start_tick, cast_release_tick. tests/core/test_stag_v3.gd (22), core suite 546 pass, three smokes pass. Cross-review of Codex 8ae4d9df: PASS with four small comments, see docs/CROSS_REVIEW_thornback_v3.md. Not verified: real renderer captures, the feel of eight roots, all numbers (first guesses).

## Thornback / Glowmoth visual wiring (2026-10-30, Codex)

Owner approved V3 and said wire them. Installed344 approved pixel/anchor-identical body/FX sprites; atlas/variants and17 contact pages rebuilt. Shared Explore renderer now syncs creature_effects on every map, places shock/roots/dust below actors and pose-matched horns within actor y-sort, uses actual core telegraph geometry, supports independent multiple root IDs, and cleans up on interruption/death/transition. Approved Stag breath/walk and Glowmoth pose tables installed. Future summon uses explicit non-damaging cast_start_tick/cast_release_tick progress; regeneration links require core regen_active plus caster-owned live moths, pulses require actual HP gain. Core still needs reach125, charge6.6/24ticks, eight real hazards, five real summons, Glowmoth combat/projectiles and2%max-HP/second healing. Handoff docs/CLAUDE_TASK_thornback_balance_v3.md. No core/data/tools/harness edits. Validator/build/preview,344 parity checks, focused effect/Stag smokes, real OpenGL captures and full harness PASS (save-dependent sandbox failures resolved by normal filesystem access to isolated test saves). Live captures distinguish natural attacks from future-rule fixtures; new rules not playtested/implemented. Details art/reference/thornback_fx_review_v3/LIVE_INTEGRATION.md. Graphify unavailable; Claude cross-review and final owner judgement pending.

## Thornback V3 balance previews â€” review only (2026-10-30, Codex)

Owner requested slam x2.5, faster charge, eight eruption sites, and 2% HP/second while any summoned Glowmoth survives. New offline review clips in art/reference/thornback_fx_review_v3/: revised_attacks.gif and moth_regeneration.gif. Slam125px; charge proposed6.6px/tick,24strike ticks (1.5x speed, same travel); eight independently warned radius34 sites; healing fixed2%max/second total, stops when last summoned moth dies. Native384x216, GIF3x, palette/hard-alpha/GIF timing/eight-site/healing-stop/approved-moth hashes pass. Visually inspected contact, temporal samples and final healing state. No runtime/core/data changes or Godot/full-harness run; real collision/renderer verification pending approved integration. Handoff docs/CLAUDE_TASK_thornback_balance_v3.md distinguishes owner requirements from proposals.

## Thornback richer FX + five-moth chant â€” review only (2026-10-30, Codex/Astra)

Owner approved Glowmoth visuals; approval and hashes recorded without changing approved GIFs. Owner requested richer Thornback FX with Astra and a new chant making antlers glow then spawning5 moths, to review before wiring. Astra sidecar gpt-6-astra produced strengthened existing slam/charge/root FX at art/reference/thornback_fx_review_v2/attacks_astra/thornback_existing_attacks_fx_4x.gif; technical review PASS (horn registration, body/telegraph protection, palette/hard alpha, decoded GIF timing). Parent produced summon/chant_summon_five.gif:8s,160 review frames, pose-following antler glow, runes/energy seeds, five portals and exactly5 unchanged approved moths visible after frame84. Native body/FX layers and anchors/timeline supplied; source palettes, unclipped bodies, duration and moth-hash/count audits pass. No runtime integration or gameplay/core/data changes by this work; other agents may be editing runtime concurrently. New summon state/cooldown/spawn limits/clear positions need core support after art approval; do not treat visual replicas as actual mobs. Existing moth approval does not approve the revised Stag FX. No generator credits; Astra account usage not exposed. No full runtime harness for reference-only work. README has reproduction/limitations; owner judgement pending.

## Glowmoth / Stag animation proposals â€” review only (2026-10-30, Codex)

Owner requested idle, movement, attacks and effects, shown here before wiring. art/reference/glowmoth_stag_animation_review_v1/ contains6 animated GIFs,132 independent native pose frames and52 separate FX frames, rebuild script, anchors/timing manifest and attack contact sheet. Reuses existing creature rigs read-only; new moth hover/banked flight, new stag breathing/walk loops, charged spirit orb/trail/burst and Stag slam/charge/root FX. Stag core phase lengths retained in preview; Glowmoth combat and root-cast gesture remain art proposals. Native Totoy36/hard-alpha/body-no-reserved checks and encoded GIF duration audit pass. No runtime/art src/build/core/data/tools edits; no credits. Owner approval and future real-renderer/collision review required before wiring. No full harness rerun for reference-only output; Graphify unavailable.

## Godot-editable migration, phases 0 and 1 (2026-10-30, Claude)

Python generators write editable scenes, a headless Godot baker writes the core JSON back: all five data/scenes/*_props.json round-trip byte for byte, the three prop_defs files value for value (tests/test_godot_scenes.py, 7 tests). presentation/props/ has 100 prop scenes (colliders as visible circles, cast-shadow masks, light sockets); presentation/maps/glade_layered.tscn is the spike map; neither is used by the renderer yet. Codex task: docs/CODEX_TASK_prop_scenes.md. Details in docs/GODOT_EDITABLE_PLAN.md (Progress). Not verified: the look in the editor, pixel parity of a renderer wired to them.

## Owner-marked Root Hollow lamps and shared rune glow (2026-10-30, Codex)

Owner explicitly allowed editing only the props array in data/scenes/root_hollow_layered_props.json. Removed old2 lamps; added4 at marked locations/facings (187,62 left;199,180 right;455,138 left;391,279 right), with real mirrored colliders/light sockets. Top cap kept within world. All other props and non-props fields unchanged by audit. Shared magical rune-stone glow now matches Stag glade; Root3-stone cluster has3 emitters; raised shader/planner light slots to32 (Root18 used, no drops), excludes self-owned shadow sources. Unlit puzzle pedestals stay unlit. Full harness passed; final11 Root collision/route tests and marked-lamp/night/local-shadow checks passed. Captures and limitations in presentation/review/root_hollow_final/LAMP_REVISION.md. No core changes; Graphify unavailable.

## Root Hollow lighting/depth finish (2026-10-30, Codex)

Reviewed Claude ad118e0f presentation changes: PASS, with flag-refresh/spark/catalogue checks. Added Root Hollow-only local-light projected silhouette shadows, adjusted night exposure and teal fixture pools; retained moon/contact shadows and existing native prop y-sort canopy occlusion. Live registered map captures cover full map, trails, centre, Boar red lane, Mossling gold lunge, shrine, pocket, barrier closed/open and tree front/behind. No core/data/outline/placement edits. Focused tests and fresh full harness PASSED (Python/import/core including Root Hollow route/collision tests/every smoke). Review and reproduction/limitations in presentation/review/root_hollow_final/REVIEW.md. Owner judges final appearance; no manual full-route playthrough claimed.

## Mob idle loops installed globally (2026-10-30, Codex)

Owner said "wire them". Installed24 Mossling playful-hop and36 Boar grazing frames from reviewed native sources,64x48 cells anchored32,40, with standard rebuilt atlas/contact sheets. Shared mob_view idle table selects new state names only for idle,100ms per frame. Dormant idle state_ticks is frozen, so selection uses simulation tick plus deterministic mob-id phase; pause holds frame and combat interrupts immediately. Core positions/collisions/AI unchanged. Actual Woodland renderer GIF/captures in art/reference/mob_idle_review_v1/ingame_idle.gif. Focused smoke and fresh full harness PASSED (Python/import/core/every smoke). All60 imported frames preserve the approved visible pixels. Original alert/combat states and Stag untouched. No credits; Graphify unavailable. Claude cross-review and owner in-game visual check pending.

## Root Hollow separate sprites prepared â€” collision registration pending (2026-10-30, Codex)

Owner approved no-cave v2 and asked to build it. Generated and imported 12 independent prop sprites (solid landmark tree), 24 separate cast-shadow masks and contact masks; native-size reductions preserve whole pixels and Totoy36/hard alpha. Regenerated atlas and14 contact pages. New type art/shadow metadata lives in pending_prop_art.json and pending_shadow_manifest.json because production catalogue tests require registered collision definitions; original production catalogues unchanged. Three teal light sockets prepared, existing bushes/lanterns reused. Static real-engine sparse preview: art/reference/root_hollow_v1/props_engine_review.png and props_renderer_{central,shrine,pocket}.png. Preview has21 proposed objects, open combat centre, no cave and existing y-sort/contact/moon-cast shadows/local light pools. Local lights do not yet ray-cast per-lamp prop occlusion. Live map still has blockout props/colliders; no core/data changes or collision certification. Handoff with exact dimensions/anchors/suggested bases, marked-up floor and placement list: docs/CLAUDE_TASK_root_hollow_prop_registration.md. Need Claude to register types/gate states and replace placement data before final collision/playable verification. Fresh full harness PASSED after deferring unregistered catalogues (Python/import/core/every smoke); focused catalogue and12-sprite/24-shadow audits also pass. Graphify unavailable.

## Sparse Root Hollow props/lighting concept â€” confirmation pending (2026-10-30, Codex)

Owner requested trees, bushes, roots, glowing stones/lamps and light spill/cast shadows with spacious fight floors, to preview before integration. Saved built-in imagegen composite at art/reference/root_hollow_v1/props_lighting_concept.png with exact prompt and limitations in PROPS_LIGHTING_PREVIEW.md. Visual concept only: no runtime, core, data, collision or lighting changes. Not a flattened ground replacement. New prop assets still need separate approval/import and anchors/base sizes for Claude collision registration. Wait for owner confirmation.

## Root Hollow ground proposal â€” owner approval pending (2026-10-30, Codex)

Step 1 only: generated ground painting with forest, woodland, glade and walkable guide attached; untouched raw, prompt, palette importer, 2x full map, three gameplay views, live Boar charge warning and neighbour comparison in art/reference/root_hollow_v1/. Ground temporarily installed for the real renderer. Capture fixture uses the F12 debug jump handler and hides borrowed props only for ground approval. No core/, data/, outline or prop changes. Forest/village palette helper scripts referenced by task are missing; used existing arena Lab palette snap/cleanup with 640x400 override. Ground palette/hard alpha and 58 Stag atlas/PNG/anchor audits pass. Root Hollow/Stag focused smokes pass; full harness PASSED (Python, import, core and every smoke, including Root Hollow, Stag and road Aspects). Read CROSS_REVIEW.md: FAIL, P2 false scythe sparks on previously dead nearby mobs; no other blocking finding in reviewed Claude presentation/art portions. OpenGL capture exits report one static texture leak; no successful-capture script errors. Owner judges style; no props until ground approved. Graphify unavailable.

## Fantasy gauntlet cursor (2026-10-30, Codex)

Restyled small menu hand with shaded stone-ramp metal fingers, bronze cuff and teal inset gem to match the fantasy UI. Native size, hotspot and visibility unchanged. Art validation/build/preview and cursor load/visibility smokes passed. Owner visual judgement pending. Graphify unavailable.

## Small hand cursor only for menus (2026-10-30, Codex)

Replaced blade pointer with original 16x16 hand at crisp 2x (32x32 OS pixels), fingertip hotspot (10,2). Global presentation autoload shows it on title/menu screens and when the shared TAB character menu is open; hides during gameplay and cutscenes. Group lookup covers both arena and exploration and always processes while paused. Art validate/build/preview, texture load and title/TAB/gameplay policy checks passed. Headless backend does not expose actual OS cursor visibility; policy checked directly. Graphify unavailable.

## Smaller blade cursor (2026-10-30, Codex)

Reduced approved cursor from 48x48 to 40x40 OS pixels by shortening the native blade, preserving crisp 2x pixels and tip hotspot (4,4). Art validate/build/preview and cursor smoke passed.

## Global blade cursor (2026-10-30, Codex)

Owner requested a blade mouse pointer. Added original Totoy36/hard-alpha 24x24 sprite source, crisp 48x48 OS cursor and tip hotspot (4,4) through global display settings, covering gameplay and menus. Art validation/build/preview and Godot cursor load/hotspot smoke passed. Preview in art/reference/blade_cursor/preview.png; owner appearance judgement pending. Graphify unavailable in this environment.

## Blade-trace alignment correction (2026-10-30, Codex)

Dagger and scythe regular trails now follow straight traced blade-tip displacement between authored poses instead of an invented rotation about moving grips. Both dagger tips emit paths; katana overhead fix preserved. Rebuilt sources, atlas and contact sheets; palette validation and shared-weapon Godot smoke passed. Review trace diagnostics distinguish discrete measured positions from unknown in-between motion. Runtime scene captures refreshed for owner judgement.

## Shared weapon trails integrated (2026-10-29, Codex)

Owner approved runtime integration for all three weapons and requested glow and particles. Arena and exploration now use the same hero FX entry point, pose-based trail selection, additive halo and capped blade-edge particles. No boss dependency or core changes. Corrected the third katana swing to follow its forward overhead rotation after owner feedback. Forty palette/hard-alpha sprite sources, regenerated atlas/contact sheets, original review assets and real runtime previews are included. Full harness passed all suites, including 479 core tests and the new weapon-path regression. Live capture checks passed all three weapons, both facings and both scenes, including third swings. See WEAPON_PATHS.md and art/reference/weapon_paths_review_v1/ingame/katana_alignment_v2.gif. No generation credits used. Claude cross-review and owner visual judgement remain pending; no merge. Graphify unavailable (No module named graphify).

## Weapon path effects for owner review (2026-10-29, Codex)

Requested previews before integration. `art/reference/weapon_paths_review_v1/` has a combined GIF and individual loops for Black Katana, Dual Daggers and Chain Scythe, 40 transparent FX frames for all 10 combo swings, sheets, measured blade-path metadata and a local rebuild script. Existing game sprites are displayed unchanged, with proposed violet/pale-blue/teal traces fitted to the original blade/hand geometry. Whole-pixel taper and dissolve, no reserved gold/red. FX palette/hard-alpha/unclipped checks and GIF timing checks pass; active-pose contact sheet inspected. Deliberately slowed preview cadence, no gameplay timing/range/damage changes. No runtime files changed and no generation credits used. Owner approval/integration pending; local review only. Graphify unavailable.

## Mob idle loops for owner review (2026-10-29, Codex)

Owner requested playful Mossling hopping and boar grazing, to review here before integration. Review-only files in `art/reference/mob_idle_review_v1/`: combined GIF, individual loops, 60 native transparent frames, sprite sheets and timing/pose metadata. Reuses the existing editable creature rigs without modifying their tool or runtime assets. Mossling 24x100 ms (2.4 s), boar 36x100 ms (3.6 s); combined preview 7.2 s at 6x nearest-neighbour. All frames pass Totoy 36/no reserved colours/hard-alpha/unclipped checks; pose sheets inspected. No generator credits used. Runtime integration, core wandering/movement changes and art approval remain pending. Graphify unavailable in this environment; no graph refresh claimed. Review changes remain local pending owner feedback.

## Hero effects shared by the fight and the road (2026-10-29, Claude)
The hero's combat effects (hit burst, particles and dust, parry ring, screen shake and flash, dash afterimages, and the Sprint, Echo Step and Stone Ward looks) now live in one base script, `presentation/common/hero_fx.gd`; `arena.gd` and `explore_scene.gd` both extend it, so the road shows the same effects as the fight. Mob and boss effects stay in each scene. The ExploreSnapshot hero now carries `sprint_ticks_left`. On 2026-10-29 the owner asked for the rest too: every Aspect (Breaking Edge, Gale Cut, Moon Cleave, Spirit Lantern, Phantom Cut, Sprint, Echo Step, Stone Ward) now works on the road against mobs (`core/explore_skills.gd`, hits go through `MobField.hit_mob`), with the same effects, and the katana's Black Form runs with its cut-in. Lightning Form (Dual Dagger) and Reaper's Coil (Chain Scythe) still need a boss to aim at and refuse on the road; they need a target rule for mobs (the owner's call). The damage numbers against mobs reuse the fight's skill numbers and the mob exposed multiplier and are not balanced. Smoke tests and 479 core tests pass; the road look was checked by one capture only.

## 384x216 SpriteCook UI installed (2026-10-29, Codex)

Owner approved the bronze/teal kit and explicitly chose the 384x216 base view. Completed the saved WIP: project/camera/title/intro layouts, runtime kit frames/bars/pillar/sockets, Status/Aspects/Items/Quests tabs with matching input hitboxes, dialogue/receipt/result cards, existing katana/herb/Sprint/other Aspect icons, original crisp bitmap numeral/key font and delayed exploration health ghost. Fixed duplicate inherited constants that prevented exploration from compiling. Checked single- and double-digit level labels (3 and 10), text/container insets and screen-edge boss name. Intro panels and weapon cut-ins keep their existing composition centred in the larger view. Default window 1152x648 (3x); 1536x864 supports 4x. Decision 0005 supersedes the old resolution.

Validation: full harness passed Python tests, import, core tests and every smoke suite (`art/build/arena_ui_final_regression.log`, ignored); focused menu/progression/profile/title/weapon/cut-in checks repeated after layout corrections. Standard art validate/build/preview passed; separate validation confirms all 32 runtime UI PNGs use non-reserved Totoy 36 colours and hard alpha. Inspected live 1152x648 captures in `presentation/review/ui_kit_live/` (reproducible with `tests/capture_ui_kit.gd`, isolated save). No added generation credits. Graphify unavailable in the current Python environment (`No module named graphify`); no graph refresh claimed.

Interface gap handed to Claude: `docs/CLAUDE_TASK_explore_hud_values.md` requests Edge and Aspect timers in ExploreSnapshot. Road Edge currently displays unavailable, rather than an invented amount; arena values use the existing HUD snapshot. No core edits or modifications to the owner's pending `docs/architecture.md` change. Claude cross-review and owner playtest remain pending; no merge to main.

## Village sequence, unlocks, stat points and Sprint (core and data, 2026-10-28, Claude)

Built from the owner's approved `docs/PROGRESSION_PLAN.md`. Quest data `data/quests/chapter1.json` (12 steps, 95 EXP) + `core/quest_book.gd`; `ExploreCore` pays each step once when its done flag is set, unlocks dash/attack/parry/herb slot when their task begins, filters the inputs, exposes `objective`, `unlocked`, gates the village east exit until `lesson_aspect` (`exit_blocked`), opens the Elder's chest once (`chest_opened`), and migrates older saves. Training order is now attack, dash (ring), parry, dodge. Dialogue: 10 new lines (57 of 60): "not yet" lines for Tovan, Elder, Edda, the Elder's basket talk, Edda binds Sprint (`item_received` kind `aspect`). Stat points option B: 2 per level, Vitality/Might/Agility, free respec in the village, `SaveProfile.stats`; level gives +5 health. Sprint works in the woodland once owned, socketed and unlocked; Edge refills on the road. Tests: `test_quests.gd` (9), `test_stats.gd` (11), `test_cutscene.gd`, yard, dialogue and save tests updated; mutation-checked. Codex task: `docs/CODEX_TASK_progression.md` (objective line, locks, gate banner, stats panel, debug flag `debug_all_unlocked` in every debug jump); the presentation smokes that fight need it. Not judged: pacing, numbers, feel, the texts.

## New Game intro cutscene: data and rules (2026-10-28, Claude)

Draft story in `data/cutscenes/intro.json` (7 beats: the Night of Returning Lights, one beacon answering, the failed Heartloom, strange weather, Totoy waking on the road with the broken key, Lanternfen's lantern, the rune gate opening), readable copy `docs/CUTSCENE_intro.md`, loaded and checked by `core/cutscene_book.gd`, tested in `tests/core/test_cutscene.gd` (4). The flag `intro_seen` records it (saved with the story flags, cleared by NEW GAME, so it plays on every New Game and never on Continue). The scene and the seven panels are Codex's: `docs/CODEX_TASK_intro_cutscene.md`. The text is placeholder; the owner rewrites it. Not judged: the story, art, pacing.

## Painted maps retired, Woodland Approach playable, mobs (core and data, 2026-10-28, Claude)

The owner approved the layered route. (1) Core: the painted village, forest and glade layouts, their tests and ground tools are deleted; `SceneDefs.IDS` is `[arena]`, `ALL`/`LAYERED` list the chapter; `migrate_legacy` (in `SaveProfile.record_scene`) keeps old saves loading. (2) `woodland_layered` (640x400) is the route village -> woodland -> forest: entries `west`/`east`, checkpoints, outline traced from the approved ground, 31 props with sprite-base colliders (`data/props/prop_defs_woodland.json`), both clearings (85 % free of the reserved 180x112, a 160x100 box fits) and the camp loop open and reachable from both ends. (3) Mobs: `core/mob_field.gd` + `core/mob.gd`, numbers in `Tuning.MOBS`: Mossling (gold lunge, parry it) x3 west and x2 at the camp, Thornback Boar (red charge, dash it, crashes into props) x2 east; one wake for the whole pack, 2 attackers at a time, leash and reset, hero defeat and respawn at the checkpoint, `cleared_<id>` flags, herb rewards (2/3/2) into a saved inventory, `use_herb_pressed` heals 35. Tests: `test_woodland.gd` (9), `test_mobs.gd` (20), save and route tests updated; mutation-checked. Contract: `docs/architecture.md` "Chapter route, mobs and encounters". For Codex: `docs/CODEX_TASK_woodland.md` (renderer registration, prop art merge, mob sprites, input, inventory save, sounds). Not judged: how the fights feel (first-guess numbers), pacing, whether herbs are the right reward, the look and sound of everything.

## Layered migration cleanup (2026-10-27, Codex)

Owner authorized finishing docs/CODEX_TASK_layered_migration.md. Corrected stale route/checkpoint tests, moved active scene/receipt/tutorial/bot coverage to layered maps, made all debug jumps official layered destinations, and retired painted render/lighting branches. Converted grounds, obsolete painted occluders and old capture scripts are preserved in art/reference/retired_painted_maps; original paintings and arena renderer/occluders remain. Audit of active presentation is clean of painted scene IDs. Core/save migration and core legacy layouts remain Claude-owned. Details and exact follow-up: presentation/review/LAYERED_MIGRATION_COMPLETED.md. Focused checks, editor import and windowed current-map captures pass. Final full harness passes every suite (Python, import, core and all smoke tests), including all three previously failing route suites. Log: art/build/arena_layered_migration_final.log (ignored). No core/data/tools/harness or chapter-plan edits. Unrelated architecture edit preserved; no merge.

## Approved woodland floor + props combined (2026-10-27, Codex)

Owner approved both sources. Imported ground at 640x400 and 12 props at consistent scale, hard alpha and Totoy36, with 24 separate shadow sprites, anchors and regenerated atlases/contact sheets. Combined captures: presentation/review/chapter1_expansion/woodland_full.png and woodland_view_*.png. Reproduction/limitations: art/reference/woodland_approach_v1/IMPORT.md. Standard art pipeline, Godot editor import, focused woodland smoke, windowed capture, palette/hard-alpha checks and unchanged-existing-light checks pass. Final full harness: Python, import, core and all presentation checks pass, including the new woodland smoke. The same three pre-existing routing suites fail (smoke_explore_scenes, smoke_forest_layered, smoke_layered_scenes); no full-pass claim. An initial Python catalogue check failure was fixed by keeping the review-only prop metadata local; the fresh full run passes Python. Review-only scene: no core/shared-data changes, mobs, rewards, collisions or live routes; Claude integration and cross-review remain pending. Existing chapter plan and unrelated architecture edit preserved.

## Woodland floor approved; prop source generated (2026-10-27, Codex)

Owner approved ground_raw.png. Ground is preserved. Generated a separate 12-object forest/camp prop source at `art/reference/woodland_approach_v1/props_raw.png`; exact generation and cleanup-attempt prompts in PROPS_PROMPT.md. Prop style approval is pending. Raw generated alpha has soft halos (0..254); this remains inactive source art requiring extraction, hard-alpha/palette normalization, scale/anchor checks before runtime import. A tool cleanup attempt did not reliably remove haze; no claim of production-ready transparency. No runtime changes or tests; existing chapter plan and architecture edit preserved.

## Woodland ground image v1 (2026-10-27, Codex; approval pending)

Owner requested generation of ground first, then separate props, matching the existing layered forest. Built-in imagegen produced `art/reference/woodland_approach_v1/ground_raw.png` (1586x992 RGB); references and exact prompt are in PROMPT.md. Two main clearings and optional upper loop; no solid props. This is inactive unlit reference artwork, not installed/palette-normalized. Inspect generated image for owner approval before native-scale conversion and prop work. No runtime tests rerun because gameplay/runtime assets are untouched. Existing chapter plan and architecture edit preserved.

## Woodland Approach layered blockout (2026-10-27, Codex)

Owner approved the expanded Chapter 1 route. Built the first review-only area at 640x400 with two main encounter floors and a camp loop, reusing existing native-scale terrain and 31 forest props via PropsLayer and EnvironmentLight. Files/captures/core handoff: `presentation/review/chapter1_expansion/LAYOUT.md`. Import, focused woodland smoke and windowed full-map/gameplay-scale captures pass. Full harness completed: Python, import, core and the new woodland smoke pass; the same three existing routing suites fail (smoke_explore_scenes, smoke_forest_layered, smoke_layered_scenes). No full-pass claim. Added fresh HUD-free village/forest/glade full-map captures at the owner request; Colossus arena overview remains docs/previews/arena_full_v2.png. No live routes/core/collisions/mobs/rewards changed; this is a visual blockout pending owner spatial review and Claude integration. Existing chapter plan and unrelated architecture edit untouched.

## Chapter 1 expansion layout draft (2026-10-27, Codex)

Owner requested a larger adventure route with dedicated mob spaces and the same layered visual style. Spatial draft and Claude/core responsibilities: `presentation/review/chapter1_expansion/LAYOUT.md`; review diagram: `route_blockout.png`. Proposes two additional forest areas, optional loops and encounter clearings while preserving existing village, gate puzzle, glade composition and boss arena. This is a planning artifact, not installed scenes or functioning mobs. Human route/visual approval pending. Diagram rendered and visually inspected; no runtime tests rerun because gameplay/assets/routes are unchanged. Existing chapter plan and unrelated architecture edit untouched.

## Bottom combat HUD (2026-10-27, Codex; owner review pending)

Owner sketch supersedes the portrait-panel layout below. Removed the runtime portrait from view and moved the weapon to bottom-left, health/Edge/dash meters beside it, and all three Aspect sockets into a bottom row to the right. Running Aspect icons appear above the bars; existing weapon-form icon/rings remain functional above the meters. No generic debuff collection exists in the current snapshot: no synthetic statuses were added. Actual icons and snapshot-driven values/cooldowns are preserved. Profile smoke, skills presentation smoke, and windowed profile capture pass on Godot 4.7.2. Layout assertions guard bottom placement. Review `art/build/arena_hud2.png` and `arena_profile2.png`. Full harness completed: Python, import, core and presentation suites pass; the same three previously observed scene-routing suites fail (`smoke_explore_scenes`, `smoke_forest_layered`, `smoke_layered_scenes`) on checkpoint/transition expectations. Full regression is not a pass; Claude investigation remains required. Human layout approval/readability and Claude cross-review remain pending. No core edits; unrelated architecture changes preserved.

## HUD readability pass (2026-10-27, Codex; owner review pending)

Updated the shared presentation HUD: compact teal portrait panel matching the approved cards, visible HP numbers, smaller Edge-cost plates, framed key badges and a weapon-name plate. Existing portrait, actual weapon/Aspect icons, snapshot values, socket positions and gameplay are preserved. Runtime preview: `art/build/arena_hud2.png`; damaged profile: `art/build/arena_profile2.png`. Godot 4.7.2 profile and skills presentation smoke tests and windowed profile capture pass. Full harness: Python, import, core tests and HUD checks pass; three exploration smoke suites fail (`smoke_explore_scenes`, `smoke_forest_layered`, `smoke_layered_scenes`) on route/checkpoint expectations and gate transitions. Concurrent core migration commits 4caed5f and 1c1910e arrived during this run; failures need Claude investigation. Full regression is NOT a pass. Human visual/readability approval and Claude cross-review remain pending; no core changes. The unrelated architecture edit remains untouched.

# STATUS (handoff note)

## Layered maps are the official route (core and data, 2026-10-27, Claude)

New game starts in `village_layered`; layered exits chain village -> forest -> glade -> arena and back (`data/scenes/*_layered_props.json`); `SceneDefs.migrate_legacy` + `SaveProfile.from_dict` move painted saves to the layered twin scene and checkpoint (flags, first sword, Aspects, gate, record kept; met_tovan saves stay armed, no receipt). Tests: `tests/core/test_chapter_route.gd` (6), save and layered tests updated. Core tests pass; four presentation smokes still assume the painted route (`smoke_title`, `smoke_explore_scenes`, `smoke_layered_scenes`, `smoke_forest_layered`) and `title.gd:244` hard-codes `village`: `docs/CODEX_TASK_layered_migration.md`. Painted maps stay as debug jumps until Codex retires them. Not judged: how the route plays.

## Training yard moved (core and data, 2026-10-27, Claude)

The owner accepted the proposed spot south of the forge. Painted village: `VillageLayout.TRAINING_DUMMY` (390,212), `TRAINING_DUMMY_1X` (557,303), `SOLIDS_1X` post circle (557,300); layered village: post prop and `training_dummy` object at (380,180), stand (380,196). Old colliders removed. New tests in `tests/core/test_training_yard.gd` (position, solid, nothing left at the old spot, 32/32 free on a 44 px ring, route arrival to post to forest exit, 99 % of the 96 px yard reachable). `tools/art/make_village_ground_from_reference.py --erase-old-dummy` (opt-in, default output unchanged) paints the old post out of the ground: `docs/previews/village_ground_without_old_dummy.png` for Codex to install. **The painted village is visually inconsistent until Codex installs it, removes the old depth occluder and draws the post at the new spot:** `docs/CODEX_TASK_training_yard_move.md`. The layered village is already right. Not judged: the look of the dirt patch, the roominess, the road's feel. `docs/CHAPTER1_PLAN.md` S1 notes still say (328,148) (that file holds the owner's uncommitted edit).

## First sword, unarmed start, item receipts, combo fix (core side, 2026-10-27, Claude)

Done from `docs/CLAUDE_TASK_village_playtest_polish.md` items 2 and 3 and Codex's P2 on `771729d`: the hero starts unarmed (`ExploreSnapshot.armed`, flag `received_first_sword`); Tovan's first conversation ends with a data grant (`grants` in `data/dialogue/chapter1.json`) that sets the flag and emits `item_received` once (finished or skipped; never again on a second talk, reload or scene change; NEW GAME resets); the training yard needs the sword; older saves that met Tovan are migrated silently to armed. `hero.combo_index` and `attack_speed_mult` in the explore snapshot are the player's real values (Codex P2 fixed, mutation-checked). Tests: `tests/core/test_first_sword.gd` (9). Contract: `docs/architecture.md` "The first sword and item receipts". **For Codex:** use `snapshot.armed` for the unarmed art (the review grids are not installed yet), call `Explore.show_reward` from `item_received`, set `received_first_sword` for debug jumps that should be armed, and decide what the character menu shows before the handover. **Not done (needs the owner):** moving the training yard (item 1): the painted village needs a new ground painting and the owner has not chosen the proposed spot, so no coordinates changed. Not judged: whether the handover reads well, the unarmed look.

**Cross-review of Codex `6fbc499` and `1c53465` (presentation): PASS, no blocking finding.** Checked `explore_scene.gd`, `practice_view.gd`, `village_audio.gd` against the core contract: flags restore on every core and save on `flag_set`/`dialogue_ended`, the typing-reveal press is not sent to the core, telegraphs and events are consumed as documented, `lesson_aspect` is set only after a confirmed equip. Low: (1) `item_received` is not consumed yet (`show_reward` is only a hook); (2) hero art ignores `snapshot.armed` until the unarmed set is installed; (3) debug jumps into the village start unarmed with a fresh profile, set `received_first_sword` there if wanted. One fixture fix by me: `tests/smoke_village_tutorial.gd` now sets `received_first_sword` (the post wakes only for an armed hero). Not judged: dialogue and tutorial look, the music mix, the effects.

## Owner's sounds (2026-10-27, Claude)

The owner made 22 sounds on ElevenLabs sound effects (lightning, Aspects, forest puzzle, Stag, tutorial, ambience, beacon) and brought `electric_shock.mp3` for the Dual Dagger skill. Cleaned copies: `data/audio/owner_sounds/` (silence trimmed, normalised, fades; `sources.json` has origin and open licence questions). Task for Codex: `docs/CODEX_TASK_sounds.md` (which sound goes on which event). The downloaded CC0 candidates stay uncommitted in `data/audio_candidates/` as spares. Open: ElevenLabs plan licence, source of the YouTube file, a dialogue blip, the ambience loop seam. Nothing was heard by an agent.

## Village playtest polish and Claude handoff (2026-10-27, Codex)

Owner found the dummy yard cramped, requested boss-like swing/parry effects and sounds, soft village music, a new unarmed arrival sheet, and item/weapon receipt popups. Confirmed sword comes from Tovan before training. Owner explicitly chose to leave required core changes to Claude. Concrete task/contract/coordinates/tests: `docs/CLAUDE_TASK_village_playtest_polish.md`.

Live now: imported slash/parry/hit flashes plus existing recorded combat cues (`practice_view.gd`, `village_audio.gd`), original quiet 26.667s village instrumental loop (score/provenance alongside WAV), and approved compact training cards. Receipt UI (`reward_popup.gd`, `Explore.show_reward`) supports queues/icons/quantities and waits through dialogue/menu; it is tested/captured as a fixture, **not yet connected to a core reward event**. No actual item grant was invented in presentation. Unarmed ImageGen sheet and 18 normalized hard-alpha/Totoy36 grids are review-only under `art/reference/hero_unarmed_v1/` (not in art/src/atlas/runtime). Exact prompt summary, references and normalization are in manifest.json.

Roomier yard is **a proposal, not a live move**: `art/reference/training_yard_relocation_v1/village_layered_proposal.json` dummy(380,180), stand(380,196); painted candidate(390,212), stand(390,228), awaits matched core/ground cleanup. 44px radius-ring probe: current layered27/32 free points, proposal32/32; painted proposal32/32 (hero radius6). Probe is not a full route audit. Windowed proposal/popup/slash/parry screenshots in the same folder. Old runtime layout stays coherent until Claude changes it.

Focused tutorial smoke passes for both villages, including imported slash presence, recorded swing/parry cues, village loop setup, reward queue/quantity/blocking and prior dialogue/training/save checks. Windowed polish captures and clearance probe pass. Full harness regression passed (Python suites, Godot import, core tests and every smoke suite; `art/build/arena_village_polish_regression.log`, ignored). Focused tutorial smoke also passed after the brief successful-parry pose hold was added. Human art/audio/layout approval, real reward grant/unarmed integration and Claude cross-review pending. No core/tools/shared runtime data edits.

## Training cards match the shared UI (2026-10-27, Codex)

Owner requested the training prompt/checklist match the other cards. Reused `UiPanel` teal frame, corner gems, Cinzel titles and real-font body. After seeing the first large draft, owner requested smaller cards. Current compact candidate: 184x29 prompt in the upper-left, 134x29 two-column checklist in the bottom-right (about half the previous combined footprint), shortened copy, map-derived key badge, completed/current/pending colours and current-lesson underline. Training feedback (retry/learned/completion) appears inside the card; scene-name toast is hidden during practice to avoid overlap. No core or gameplay changes. `smoke_village_tutorial.gd` passes for both village variants; windowed gold/red/dialogue/controls/hit captures under `art/reference/tutorial_cards_compact_v3/` (`capture_village_tutorial.gd -- --compact-v3`). Earlier large draft remains in `tutorial_cards_v2/`. Owner approved compact v3 ("yeah thats good"); Claude review pending. No full regression repeated for this drawing-only change; the preceding implementation's full regression passed.

## Village tutorial and dialogue presentation (2026-10-27, Codex)

Implemented `CODEX_TASK_dialogue.md` together with `CODEX_TASK_tutorial.md` in presentation and tests. Snapshot-driven portrait dialogue with case-preserving text, 38-character/second reveal, first-press reveal/second-press advance, E/Enter/Space next, Escape skip, modal input priority and save restoration. All six existing NPC portraits are available. Shared HUD fonts and teal panel; no dialogue text or lesson rules copied into presentation. Controls card appears on a village's first visit and persists `seen_controls` on dismissal. Input-map labels supply move/dash/interact/menu and post prompt keys; attack/parry already use `Bindings.read_frame`. The post draws the fight's gold/red warnings and markers, hero combat poses, event-driven hit/parry sparks, hit glow (both villages) and layered dummy wobble. Snapshot lessons/hit counts drive prompts/checklist; core events drive retry/learned/completion feedback. Successful Aspect equip sets and saves `lesson_aspect`. Story flags restore on every exploration core entry and save on flags/dialogue end.

Focused verification: `smoke_village_tutorial.gd` passes in painted and layered villages (Mira reveal/advance/skip, every line and portrait fit, actual walk to post, 3 hits, timed parry/dodge, four lessons/completion/save/reload/follow-up, rejected/accepted Aspect equip, remapped dash label). Updated old bubble assertions in exploration/layered smoke tests; both pass. Windowed review captures under `art/reference/tutorial_review_v1/`: controls, dialogue, gold/red warnings and post hit. These are for human visual/playtest review; timing, teaching quality and feel are unjudged. Full harness regression passed: Python suites, Godot import, all core tests and every headless smoke suite including `smoke_village_tutorial.gd` (log `art/build/arena_tutorial_regression.log`, ignored); known certificate-store warning persists. No core, tools, shared data, route or art-source changes. Claude cross-review of this implementation pending.

**Cross-review of Claude tutorial core (`771729d`): FAIL, P2** at `core/explore_core.gd:251`: `snapshot().hero.combo_index` is hard-coded to 1 although the training player can perform later combo swings. ArenaAnimation therefore shows swing-1 poses while the core resolves another swing. Claude should copy `player.combo_index` (and the locked attack speed multiplier when constructing the combat snapshot). No core edit made by Codex. Cannot judge whether training is fun, fair or paced well. This finding does not block the basic lessons, which pass through the real presentation.

## Village tutorial: the training post (core side, 2026-10-27, Claude)

`core/training_yard.gd` + `ExploreCore.training`: once Tovan has been heard (`met_tovan`) the hero may attack and parry within 96 px of the training post, and the post teaches dash, attack (3 hits), parry (a gold warning) and dodge (a red warning), each setting `lesson_<name>`; all four set `training_done`. Practice hits cost nothing; the warnings use the fight's `Telegraph` geometry and appear in `ExploreSnapshot.telegraphs`; hint, lessons and hit counter in `ExploreSnapshot.training`. Dialogue: `tovan_graduate` / `tovan_after`, `edda_aspect_done` (flag `lesson_aspect`, set by presentation when the menu equips an Aspect); the book is 47 of 60 lines. New events `training_post_hit`, `training_hero_hit`, `training_dodged`. Tests: `tests/core/test_training_yard.gd` (14), 1 more in `test_dialogue.gd`. Contract: `docs/architecture.md` "Training post and the village tutorial". Codex task: `docs/CODEX_TASK_tutorial.md` (key mapping for attack and parry in exploration, prompts, warning drawing, hit effects, controls card). Not judged: whether the post's timing (54-tick warning, 90-tick rest) teaches well, the feel of fighting a post, the text.

## Chapter 1 dialogue: core side done (2026-10-27, Claude)

Cross-review of Codex 8aa02ad (glade arch and clear approach): PASS, plus a permanent radius-6 test that only the arch gap leads to the arena exit (`b078e84`). Then the dialogue core: `core/dialogue_book.gd`, `data/dialogue/chapter1.json` (PLACEHOLDER lines for Mira, Tovan, Edda, elder, child, worker: 40 lines of the 60 budget; the owner rewrites them), the conversation state in `ExploreCore` (interact on an NPC starts it, the hero stops, interact = next line, `skip_pressed` ends it, flags set on the end), new events `dialogue_started` / `dialogue_advanced` / `dialogue_ended` / `flag_set`, `InputFrame.skip_pressed`, `ExploreSnapshot.dialogue` and `story_flags`, `SaveProfile.story_flags`. Contract: `docs/architecture.md` "Dialogue and story flags". Tests: `tests/core/test_dialogue.gd` (16). Task for Codex: `docs/CODEX_TASK_dialogue.md` (box, portraits, typewriter, key mapping, save on `flag_set`, pass the flags into every core). The painted and the layered village both talk (same NPC ids). Not judged: how the lines read, the pacing, the box's look.

## Glade arch: clean approach APPROVED (2026-10-27, Codex)

Owner approved the runtime candidate: "yes thats good". Owner supplied a sketch: arch aligned to the dirt trail, a solid bush on each side preventing side access, clear approach. Moved arch feet to (492,62), left bush to (440,62), right bush to (540,62); removed bank-left, bank-connector and approach-left bushes (21 placements). Ground pixels and approved assets/lighting unchanged. Runtime/collider captures: `art/reference/layered_forest/review/playtest_fixes/clean_approach_v1/`, including `arch_preview.png`. Added capture flag `--clean-approach`; updated placement counts and made the sealed-opening smoke fixture follow the arch position.

Verified Godot 4.7.2; all 13 focused glade tests pass (walking/dashing through opening, both exits, solid approaches, Stag reach 91%); collision smoke passes including no side bypass with the opening temporarily sealed; Python glade art contract and windowed captures pass. Known certificate-store warning persists. Full harness regression passed (Python suites, Godot import, all core tests and every headless smoke suite), log `art/build/arch_clean_approach_regression.log` (ignored). Claude cross-review pending. Human judges composition/game feel. Preserve unrelated `docs/CHAPTER1_PLAN.md` edit. No merge.

## Next Codex session: owner requests a fresh glade arch/path redo (2026-10-27)

Read **docs/CODEX_NEXT_SESSION.md** before acting on older tasks. The owner requested a new session and a redo following the latest upper-right arch/left-bush/narrow-approach iterations. The current visual composition is not approved as finished; scope is the immediate glade arch/bush/path discussion, not an automatic regeneration/revert of the entire project. Await the owner's fresh composition instructions/reference before more speculative layout edits.

All work through **ba1cc3b** is committed and pushed on `agent/game/chapter1-dev`; nothing merged to main. Most recent full background regression passed; final connected-bank placement also passed 13 focused glade tests, art/placement checks and runtime captures. These are technical checks, not art approval. **Preserve the ongoing uncommitted docs/CHAPTER1_PLAN.md edit.**

The focused next-session note records current coordinates and source files, debug keys, the owner's scoped data-edit authorization, approved night lighting/art, log/rock/root/antler fixes, the critical mirrored-prop draw-origin correction, Claude's middle-tree fix, test/capture commands, remaining low findings and what must not be repeated. Older forest task notes are completed/history. This turn changes documentation only; it does not start the redo or revert any code/art.


## Forest: the middle tree's behind pose, review of Codex's f70ad0f (2026-10-27, Claude Code)

**The finding was right:** with the tree at feet (252,92) and the outline's top edge at y 78-84 there, only a pose beside the trunk was reachable (281,90), and the tree covered the hero just 48 % there (leaf fringe, no trunk; measured on the sprite). **Layout change (shared data, art untouched, route untouched):** `tree_middle` now stands at feet **(252,108)** (the trail starts at y 125; nothing on the route moved) and the outline vertices (230,78) and (300,84) moved to **(230,70)** and **(300,74)** (still the lit lawn, the undergrowth starts near y 55). That opens a pocket behind the trunk. **Pose for the final capture: hero feet (248,88)**: the walking bot (`ExploreBot.plan(size, obstacles, start, Vector2(248, 88))`, its padded grid reaches it) walks there with the real collision, he is north of the tree's base (drawn behind it) and the tree's pixels cover 90 % or more of his body. `tests/core/test_forest_layered.gd::test_the_middle_tree_has_a_reachable_behind_pose` guards it (walks, checks y < 108, measures the cover on the cut-out); the other forest tests (gate closed/open reachability, spots, solids from 8 directions, decor, bot route) still pass. Codex's search in `smoke_forest_layered.gd` takes the first reachable point (distance 4, dx +36 = (288,104), little cover) and would not pick this pose by itself: use the explicit pose above and drop the tree_middle exception.

**Review of f70ad0f (layered forest rendering): PASS**, no blocking finding. State handling matches the core contract (`_refresh_props` on scene entry, `switch_lit`, `gate_changed`, the debug toggle; the gate is saved on `gate_changed`), 25 types have metadata and masks, the two Python filters I added are gone, the earlier findings are fixed (named shadow-pass uniforms, light-budget warning, fixtures moved to `local_lights.json`, `quit(1)` in the night smoke, firefly regions, canvas-transform culling). Low findings: (1) `presentation/explore/explore_scene.gd` `toggle_gate()` saves, then the queued `gate_changed` saves again (harmless double write). (2) `presentation/common/ambient_fireflies.gd:19` `regions[index % regions.size()]` would divide by zero for a supported scene without regions in `ambient_regions.json` (all four have some today); add a guard or a test. (3) `tests/smoke_forest_layered.gd:86-93` picks the first reachable pose, not the one with the most cover, so the "behind" captures can show a hero barely overlapped by the prop; prefer a pose with at least half of his body covered (the middle tree: (248,88)). **Cannot judge:** the forest night look, the glow colours, firefly regions on the art, game feel.

## Layered forest: extraction, states, puzzle, core scene (2026-10-27, Claude Code; sources APPROVED by the owner the same day)

Normal split (`core/`, `tools/`, `data/`, `tests/`, docs; no `presentation/`, no `art/`). The generated forest ground and prop sheet in `art/reference/layered_forest/` were approved by the owner on 2026-10-27 (after the findings below were shown); the gate width and the single signpost board were accepted as they are.

- **Extraction:** `tools/art/extract_props.py --merge --world-width 455` (factor 0.296, the ground's 1619 -> 480 scale: the gate comes out 2.5 heroes tall, trees 3 heroes, pedestals one hero) -> 25 `forest_*` types (the duplicate pedestal skipped with `-`); output in **`data/props/cutouts_forest/`**, not in `art/` (needs no authorization; Codex copies it). Alpha is already hard. `prop_defs.json` now has 76 types (20 glade, 31 village, 25 forest); the extractor also rewrote the file's top-level `sheet`/`scale` hints (last sheet wins, unused by the code).
- **Pairs normalized** (`tools/art/normalize_state_pairs.py`, new): `forest_pedestal`/`forest_pedestal_lit` (26x49, anchor 13,49, overlap 0.90) and `forest_gate_closed`/`forest_gate_open` (124x87, anchor 61,87, overlap 0.71: the generator drew the open gate's roots differently, the trunks and the ground line coincide). Same canvas, same anchor, pixels copied, bottoms together. Colliders hand-tuned and locked: pedestals identical in both states; the closed gate = two trunks + a continuous doorway row (spacing 9 under the hero's 12), the open gate = the same trunks only (68 px walkway).
- **States (core):** `PropScene.placements/prop_colliders/build(scene, defs, states)`; a row's `when` (`gate_open`, `lit:<id>`) + `on_type`; `validate` checks the two types share size and anchor. `ExploreCore`: `lit_switches`, `puzzle` in the scene def, E on a pedestal lights it (`switch_lit`), both lit opens the gate (`gate_changed`), snapshot `lit_switches` + `gate_open`, an open gate (the saved flag) comes back with both lit, debug close unlights. `SceneDefs.FOREST_LAYERED` added to `LAYERED`; `build_obstacles(scene, gate_open, lit)`. The painted forest has no `puzzle`: unchanged.
- **Scene data** `data/scenes/forest_layered_props.json`: 28 placements, the painted forest's entries/exits/checkpoint roles/5 interactions, gate across the climb to the top exit (closed: the exit and the north entry are unreachable; open: reachable). Ground path `presentation/forest/forest_layered_ground.png` is still to be created by Codex.
- **Tests:** `tests/core/test_forest_layered.gd` (14: data valid, 25 types classified, states share a canvas, placements show states, bad state rows rejected, route and puzzle, lighting both opens the gate, painted forest unchanged, saved open gate, closed gate blocks walking and dashing and open lets the hero through, all spots free and reachable closed/open, never inside a solid prop from 8 directions walking and dashing, decor walkable, bot path only when open, determinism; mutating the closed gate's colliders makes 5 of them fail), `tests/test_forest_extraction.py` (3), `test_layered_progress.gd` extended (forest ground pending), the village test counts glade types by prefix (it broke on the shared defs file again). `preview_layered_glade.py` takes `--scene forest_layered` and `--state-on`.
- **Cross-review of Codex's aad352e and 96177a8 (night ambience, fireflies, forest/glade lighting): PASS, no blocking finding.** Findings (all low, for Codex): (1) `tests/smoke_night_ambience.gd` uses `assert()` and never calls `quit(1)`: a failed assert leaves the script hanging until the harness's 300 s timeout instead of failing cleanly; use the `expect`/`failures` pattern of `smoke_layered_scenes.gd`. (2) `presentation/common/environment_light.gd` (the `scene == &"glade"` block) hard-codes four painted-glade fixture positions in code; move them to `local_lights.json` or a data file. (3) The emissive pass is now a named uniform (`emissive_pass_alpha`, good) but the shadow pass still keys on vertex alpha 0.30/0.20 (`props_layer.gd:105`, `explore_scene.gd` `_draw_actor_cast`, `overhead_light.gdshader`): same advice as before. (4) `ambient_fireflies.gd` places motes over the whole map regardless of walkable ground or props (cosmetic: some will hover in dark undergrowth or inside a trunk). (5) `_visible_world_rect()` branches on `camera.enabled` for the capture mode; fine, but a production path shaped by a capture tool. (6) `prop_placements` is still built without states and lighting is only refreshed on scene entry: the forest needs both on `switch_lit` / `gate_changed` (task for Codex, see `docs/CODEX_TASK_forest_layered.md`). **Cannot judge:** how the fireflies, the teal glow or the forest night look; whether the ground and sheet are good art; the gate's width against the trail; game feel.
- **Owner decision (done):** approved `forest_ground_only.png` and `forest_props_sheet.png` (findings shown: one signpost board instead of two arrow boards, the third fern slot reads as a small bush, the gate is 124 px wide against a 50 px trail; a narrower gate means a new generation or a smaller scale for that prop). The forest overlay is `docs/previews/forest_layered_overlay.png` (closed) and `_open.png`.
- **Handoff:** `docs/CODEX_TASK_forest_layered.md` (palette conversion of the ground to 480x288, sprite cleanup with one padded size per state pair, prop_art data, state-aware placements and lighting refresh, sockets, debug jump key, smoke test, review captures).

## Review of Codex's layered village/glade rendering and night look (2026-10-27, Claude Code)

Reviewed f225d05 (layered rendering, fitted gate path, contact shadows) and 0c4ffde (separate cast masks, soft moonlit night, warm fixtures). The human chose the SOFT night look: keep it. Canonical capture `art/reference/shadow_layers/night_selected_on.png`. Debug: 5/F7 village_layered, 6/F8 glade_layered, 7/F9 lighting toggle.

**Verdict: PASS** (no blocking finding). Done on my side: both shared `ground` strings now point at the runtime grounds (`village_layered` -> `res://presentation/village/village_layered_ground.png`, 571x336; `glade_layered` -> `res://presentation/forest/glade_layered_ground.png`, 560x336); new `tests/core/test_layered_progress.gd` (6 tests: grounds are in presentation/ and the scene's size, save round trip for both scenes, a foreign checkpoint is dropped, CONTINUE places the hero on the checkpoint without re-announcing it, reaching a checkpoint emits and records it once, every exit leads to a real scene and entry); `tests/run_tests.gd` now FAILS when a test script has a parse error (before, it printed the error and exited 0 with "0 test(s)"). The normal chapter routes are NOT switched.

**Geometry contract (checked by script against `art/reference/*/props/*.png` and `art/build/sprites.png`):** all 31 village cut-outs equal their `trim` region of the atlas pixel for pixel, trim is left/bottom aligned and equals the defs size, and every header anchor is within 0.5 px (x) and exact (y, after the top padding) of the shared anchor. The 20 glade frames hold the cut-out at (0,0) with exact anchors (padding right and bottom, drawn untrimmed, harmless). Placements and sizes unchanged.

**Findings (all for Codex, none blocking):**
1. [low] `presentation/explore/explore_scene.gd:42-47` still has `GROUNDS` entries for the two layered scenes and the comment "while Claude updates the shared scene files": delete both entries; `ground_texture` already falls back to the shared data.
2. [low] `presentation/common/overhead_light.gdshader:62-65` finds its shadow pass by vertex colour (black, alpha under 0.5) and picks the blur radius from alpha > 0.25; the values live in `props_layer.gd:105` (0.30) and `explore_scene.gd` `_draw_actor_cast` (0.20). Works, but a rename or alpha change breaks it silently: give each pass a named constant shared by both files (or a uniform).
3. [low] `presentation/common/environment_light.gd:28-30` drops lights beyond 16 without a warning (the village uses 10). Add a `push_warning` or a test.
4. [low] `presentation/common/props_layer.gd:28` branches on `frame.has("ax")` for tool-only contract tests: a production path shaped by test fixtures. Prefer a flag or fixture frames that carry `ax`.
5. [low] The debug jumps save the layered scene as the CONTINUE point (same as the painted debug jumps), so CONTINUE after a 5/F7 jump opens the layered village while its east exit leads to the painted forest. Fine for now; decide when the human switches the routes.
6. [info] The smoke test covers the village completely (walks, interactions, exit, jumps) but only loads the glade: no glade interaction/exit walk through the explore scene (core tests cover it).
7. [info] The shader's value noise uses `fract(sin(...))`, which can differ between GPUs: visual only.

**Cannot judge:** whether the night look, the shadow softness and the lamp glow look good, whether the gold/red combat cues stay readable on the dark ground (none exist in exploration yet), collision feel and hero-behind-prop feel in play (the walking captures exist; the human decides). Performance was not measured.

**Verification:** `python harness/checks/run_tests.py --worktree .` (background): Python tests, import, core tests and all 27 smoke suites passed, including `smoke_layered_scenes`, `smoke_props_layer`, `smoke_depth_occluders`, `smoke_explore_scenes`. Remaining work: Codex fixes 1-4, the human's play test and decision to switch the chapter routes, then the forest redo (waiting for the human's images, needs the root gate open/closed state in the scene format).

## Layered village source images generated (2026-10-27, Codex, art APPROVED)

The human asked Codex to generate Lanternfen assets matching the game, using `docs/LAYERED_VILLAGE_FOREST.md`. Built-in ImageGen used both `art/reference/lanternfen_village_target.png` and the approved `art/reference/layered_pilot/review/glade_full.png` as style references. Original ground-only image and two prop sheets saved in `art/reference/layered_village/` as `village_ground_only.png`, `village_props_a.png`, `village_props_b.png`. Sheet B's closed-lid barrel was corrected; v1 preserved. Prompt/provenance and extraction caveats in that folder's README and generation.json. No gameplay wiring or palette conversion yet; scale, exact Totoy36, hard alpha and fringe need extraction-stage checks. Forge includes adjacent bench/anvil: avoid duplicate placement. The human approved the ground and both selected prop sheets on 2026-10-27. Claude extraction/shared data comes next, followed by Codex palette/scale/edge checks and presentation review. No runtime regression for inactive source references. No core/tools/harness changes.

## Layered Lanternfen village: extraction, tuned colliders, shared data, core scene (2026-10-27, Claude Code)

Claude Code (normal split: `core/`, `tools/`, `data/`, `tests/`, docs, plus the generated cut-outs in `art/reference/layered_village/props/`; no `presentation/`, no `art/src`). Sources approved by the human: `art/reference/layered_village/village_ground_only.png`, `village_props_a.png`, `village_props_b.png` (NOT `village_props_b_v1.png`). Interface: `docs/architecture.md` "Layered scenes" (village paragraph).
- **Extraction:** `tools/art/extract_props.py --merge` on both sheets with unique `village_*` names (sheet A: gate, cottage, east tree, forge, big tree, shrine, standing stone, lamp post; sheet B: 23 of its 25 props). The anvil and the bench of sheet B are NOT extracted (`-` in `--names`): the forge sprite already contains its own anvil and bench. 31 village types merged into `data/props/prop_defs.json`; the 20 glade entries untouched (checked by tests). Contact sheets: `art/reference/layered_village/props/props_contact_a.png`, `props_contact_b.png` (base line cyan, colliders orange). Cut-outs are clean: hard alpha, palette-only (no gold/red/magenta), the gate's openings and holes survive, anchors sit on the lowest opaque row; **no asset needs a green-background revision**, the magenta key was enough (`tests/test_village_extraction.py`).
- **Scale (calibrated against the 34 px hero):** sheet A at `--world-width 425` (factor 0.26): the cottage door is about 39 px (measured by eye on the sheet), the shrine's statue about 36 px = one hero. Sheet B was generated at a different scale: at 425 the dummy would be 50 px and the barrels 37 px, so it is extracted at `--world-width 320` (factor 0.196): barrels 28 px, crates 31, chest 33 wide and 28 high, dummy 38 (1.1 hero), shelf 34. Heights in hero units: gate 2.9, cottage 3.2, forge 2.6, trees 3.4-3.7, shrine 2.5, standing stone 2.1, lamp post 2.5, small props 0.6-1.1. **Proportions the human should judge:** the gate's door leaf is about 60 px high (1.8 hero) against the cottage door's 39 px (a ceremonial gate, but it reads big); bushes and ferns are 0.9 hero tall (large for ground cover); mushrooms 0.7 hero (large); the two big trees 116-125 px. Nothing was rescaled per prop; if one looks wrong, say which and Claude re-extracts it with its own factor.
- **Colliders (hand-tuned from each cut-out's measured lower edge, all `"locked": true` with a `note`):** gate = left pillar (2 circles) and door leaf + right pillar (3 circles), a 27 px clear passage between (the right group's base is 12 px higher in the picture than the left pillar's); cottage = both wall bases (10 circles; the front corner is at dx +12; the door is solid); forge = stone body, anvil stump and bench legs (8 circles); trees, shrine, stone as base rings; barrels one circle each; the tipped barrel by its body (its anchor sits on spilled grain); slabs along their lower edge. Decor (walk-through): both bushes, both ferns, both mushroom clusters, the bucket, the rope.
- **Scene `village_layered` (`data/scenes/village_layered_props.json`):** 34 placements, walkable outline of the lit ground (closed at the west, the south path closed like the painted village, the east road is the opening). The new ground has different roads than the painted village, so points were placed for it, keeping roles and order: arrival (74,146) just south of the gate's opening, return (546,172), exit `to_forest` (565,150,6,42), checkpoint `village_layered_gate`, Mira (104,152) by the gate, Tovan (316,114) at the anvil, Edda (448,128) beside the cottage door, elder (134,310) by the shrine, child (262,190) on the crossroads, worker (332,232) by the crates; chest use spot (52,278), door knock spot (428,124), dummy spot (345,134). The shelf (sheet B) stands against the forge yard's back edge because the cottage sprite already has its own shelf by the door.
- **Core:** `PropScene` reads `npcs` and `objects` (`scene_def`, `validate`), `SceneDefs.VILLAGE_LAYERED` in `SceneDefs.LAYERED` (not in `IDS`; forest -> village is still the painted village); `build_obstacles` adds the NPC circles. `tools/art/preview_layered_glade.py --scene village_layered` writes `docs/previews/village_layered_overlay.png` and prints what is reachable.
- **Tests:** `tests/core/test_village_layered.gd` (9: data valid and all 31 types classified, renderer interface and anchors, the cast/exits/entries equal the painted village's, every entry/checkpoint/NPC/use spot free and reachable and targeting the right thing, eight-direction walk and dash vs every solid prop, decor walkable, the gate passage open for walking and dashing and its pillars solid, bot arrival -> exit and back, determinism and random walks), `tests/test_village_extraction.py` (4). Mutation-checked: plugging the gate passage, making a fern solid and putting a barrel on Edda's door spot each fail the tests.

**Codex handoff (village):** (1) convert `village_ground_only.png` to Totoy 36 at 571x336 into `presentation/village/` (new file; the painted `village_ground.png` stays) and tell Claude, who changes `ground` in the scene file; (2) clean the 31 cut-outs into `art/src/village_*.txt` (`# anchor:` = the defs' `anchor`, pad only top/left/right to multiples of 8 and report padded sizes and anchors; same rules as the glade); (3) draw `village_layered` in `presentation/explore/explore_scene.gd` with `props_layer.gd` from `PropScene.placements(SceneDefs.layered_data(&"village_layered"), PropScene.load_defs())`, the NPCs and the chest/door/dummy interactions as in the painted village (the chest, door and dummy are props: no extra sprite), the ambient tint and shadows; `SceneDefs.is_known` is already true for the id (same trap as `glade_layered`); (4) a debug jump key to it and a smoke test (load, walk behind and in front of the gate, forge and cottage, talk to an NPC, leave by the east exit); (5) review captures. The rune gate's door leaf is in the right group's colliders, so it is solid.
**Cannot judge:** the art style and the match between the layered and the painted village, prop scale (see above), how the gate passage and colliders FEEL, whether the layout of props on the new roads looks right (the human judges `docs/previews/village_layered_overlay.png` and the game), shadows and tint.
**Dependency to know:** `tests/core/test_glade_layered.gd` and `test_village_layered.gd` preload `presentation/common/props_layer.gd`, which is still an UNCOMMITTED file of Codex's: commit it with its art, or a clean checkout cannot parse those two tests.

## Layered Stag glade: shared data, colliders, core scene entry, review of Codex's art (2026-10-27, Claude Code)

Claude Code (normal split: only `core/`, `tools/`, `data/`, `tests/` and docs touched). Built on Codex's approved candidate (entry below). Interface: `docs/architecture.md` "Layered scenes".
- **Data (one authoritative arrangement):** `data/props/prop_defs.json` (20 types, ALL hand-tuned and `"locked": true`, each with a `note`; the extractor's blanket solid defaults are not used) and `data/scenes/glade_layered_props.json` (the 20 approved placements, unmoved, plus `shadow_radius`; outline, entries, exits, checkpoint, `stag_start`, `fight_area`). `presentation/forest/glade_props.json` is now only Codex's review fixture; a test fails if it drifts.
- **Colliders (tuned against the visible bases, `docs/previews/glade_layered_overlay.png`):** solid = five standing stones (two circles on the stone body, not the foliage ring), three rocks + the rock cluster, tree (trunk and root flare, 5 circles), stump, log (6 circles along its rising lower edge), thorn bush, tall bush `glade_bush_1`, root arch (six circles in two SEPARATE feet; the ~24 px gap stays open). Walk-through decor: `glade_bush_2`, both ferns, the antler, the mushrooms. The outline had to be widened a little at the left and bottom rim so the rim decor (fern 2, mushrooms) can be stood on.
- **Outline, openings, transitions:** walkable outline of the lit clearing and both trails; the bottom-left trail is the entrance (rect 0,306,8,30 -> forest `north`, entry (24,318), checkpoint `glade_layered_entrance` (42,312)); the top-right trail is the exit (rect 488,0,56,10 -> arena `start`); the hero can also reach it through the arch's gap.
- **Core:** `core/prop_scene.gd` (`placements` -> `Array[Dictionary]` as `props_layer.gd` takes it, `scene_def`, `fight_room`, `build`, `validate`), `core/scene_defs.gd` (`GLADE_LAYERED`, `LAYERED`, `layered_data`; NOT in `IDS`, the painted glade stays the game's glade until the human switches the forest exit), `tools/art/preview_layered_glade.py` (review image + reach numbers).
- **Measured (all with the real core):** a radius-20 Stag starting at (420,165) reaches **91.0 %** of the central fight area (rule: 80 %; the painted glade had 63 %); the hero reaches the middle of the fight area and both exits from the entrance; walking and dashing from eight directions never enters a solid prop and reaches every base; the dash and the walk go through the arch's gap. Approved prop positions did NOT have to move.
- **Tests:** `tests/core/test_glade_layered.gd` (13: data valid and every type classified, placements and renderer interface, scene def, free entry/checkpoint/exits, eight-direction walk and dash vs every solid prop, decor walkable, arch gap open and feet solid, the bot walks entrance -> both exits, determinism, random walks, Stag reach, drift guard), `test_prop_scene.gd`, `tests/test_extract_props.py`. Checked by mutation: closing the arch's gap or making a fern solid fails the tests.

**Cross-review of Codex's presentation/art (verdict: PASS for the art, data interface and renderer maths; three findings to fix before the game uses it):**
1. [medium] `presentation/common/props_layer.gd` `sorted_with_actors`: one sort key (`at.y`, the anchor's row) per prop. The log is diagonal: its lower edge rises from the anchor row (dx 0) to 17 px above it at the left end (dx -59), so a hero walking just south of the left end (feet within that band) is drawn BEHIND the log although he is in front of its edge. Measured on the cut-out. Fix: split the log into two props (left and right half, each with its own anchor) or add an optional sort line per type; the others are milder (measured: arch, stump and the rocks rise up to 10-12 px above their anchor row at the ends, the thorn bush's far-left tip 17 px, the tree's roots 9 px) and can wait for the human's playtest.
2. [medium] `presentation/explore/explore_scene.gd:131`: `SceneDefs.is_known(scene)` is now true for `glade_layered` but the explore scene has no ground, props layer or tint for it. Wire it (ground from the scene file's `ground`, props from `PropScene.placements`, colliders overlay, shadows in a ground pass) before the forest exit is switched.
3. [low] The ground lives in `art/reference/layered_pilot/glade_ground_totoy36.png` (the scene file's `ground` points there). Move it to `presentation/forest/` and tell Claude (or edit the one string in `data/scenes/glade_layered_props.json`); delete `presentation/forest/glade_props.json` when the scene reads the data file.
Checked and fine: the 20 sprites' anchors and content bottoms match the defs, `sprites.json` and the extractor PNGs exactly; the mirror maths (anchor stays on the feet, tested in `smoke_props_layer.gd` and again against the real placements); props before actors at equal rows.
**Cannot judge:** whether the art looks right (prop scale: bushes and mushrooms are large next to the hero), shadows and tint in motion, how the colliders FEEL (stones 2 x r5.5 on the body are small on purpose so the Stag keeps room), whether the Stag fight is fun.

**Remaining for Codex (integration):** (a) fix review findings 1-3; (b) in `presentation/explore/explore_scene.gd` draw `glade_layered` with `props_layer.gd` (placements from `PropScene.placements(SceneDefs.layered_data(id), PropScene.load_defs())`, sprites by type id from the atlas, decor and solid alike), add a debug jump key to it; (c) a smoke test that loads the scene, walks behind and in front of two props and uses both exits; (d) when the human approves the look in play, say so and Claude flips the forest exit's `target_scene` to `glade_layered` and updates the save and test tables.

## Codex layered glade candidate (2026-10-27, art APPROVED, NOT wired)

The human approved the candidate art and look on 2026-10-27. Shared scene/collider data and a core scene entry are still missing; runtime integration awaits Claude's tasks listed below.

Generated ground-only and 20-prop sheet with built-in ImageGen using the current Stag glade target and palette-converted ground as style references. Sources, conversion notes, scale caveats and tasks for Claude: `art/reference/layered_pilot/README.md`. Ground converted to 560x336 without reserved colours; 20 hard-alpha, palette-only `art/src/glade_*.txt` sprites with base anchors and regenerated build/contact sheets. New `presentation/common/props_layer.gd` provides shared actor/prop sorting, mirrored anchored drawing, glade tint and floor-pass shadows. Proposed placements in `presentation/forest/glade_props.json` remain review-only. No core/tools/harness edits and no gameplay integration.

`tests/capture_layered_glade.gd` saved full layout and 40 scripted-walk front/behind stills under `art/reference/layered_pilot/review/`, plus four depth contact sheets (all inspected). This is a visual fixture, not collision-resolved gameplay walking. `smoke_props_layer.gd` passes asymmetric mirror anchors/depth/tie/culling checks; `test_layered_glade_art.py` passes exact palette, hard alpha, atlas pixels/anchors and dimensions. Art validate/build/preview completed in order. Full harness regression completed: Python suites, Godot import, core tests and every smoke suite passed (including smoke_props_layer). Initial import exited 0 but could not save sandboxed editor settings; subsequent checks use redirected APPDATA; Godot also logs its system certificate-store access error.

Claude tasks before integration: promote approved shared defs/placements, split arch colliders so the opening stays free, classify antler/mushrooms/ferns deliberately (extractor currently marks every prop solid), define walkable outline, audit hero approaches and radius-20 Stag >=80% reachability. Human judges style, relative bush/mushroom sizes, shadow/tint and gameplay feel. No merge.

Last updated: 2026-10-16 Ã‚Â· Branch: `main` Ã‚Â· **Everything described below is merged into `main`** (the human approved the merge on 2026-10-16: the playable combat arena, boss patterns, the hero from the human's reference art, the HUD, the Stage 2 harness and the harness-built test). Verified on `main` after the merge: validator, 57 Python tests, Godot import, 38 core tests and every smoke suite pass. The section names below still mention the feature branches they were built on; those branches and their worktrees still exist and were not deleted. Next likely steps: the human's new art from Gemini (see `docs/GEMINI_PROMPT_PACK.md`), then importer support for those sheets; more real harness runs.

## Follow-ups: glade spring and slabs removed; occluder floor tightening PARTLY done (2026-10-22, NOT committed)

Claude Code. Builds on the entry below (playtest fixes).
- **Glade, DONE (the human's decision: remove the pond and the flat slabs instead of a smaller Stag; a deliberate change from the painting):** `tools/art/make_forest_ground_from_reference.py` now has `glade_edits` / `grass_over` (`GLADE_CLEAR`): at the painting's resolution the spring (water, rim stones, pebbles, the mint glow west of it), the three lying slabs, the small stone and the round rock are painted over with the clearing's grass (the light of the grass around each hole, inverse-distance, plus the high-pass detail of two clean grass samples laid in random 9 px blocks, a 4 px dithered edge, a clamp that keeps the fill yellow-green so the snap never turns it into water). The five standing stones and the thorn ferns are protected. `presentation/forest/stag_glade_ground.png` regenerated (palette check OK, deterministic). Left: a few grey specks of the old rim haze west of the middle and a faint pale glow by the right rune stone (reads as the stones' magic; no decal added). `core/glade_layout.gd`: only the five standing stones are solid (`SOLIDS_1X` 10 circles); pond colliders, `POND_*`, `pond_centres()`, `is_pond()`, `SPRING_RADII_1X` removed; `SPRING` (307,175) stays as the ring's walkable middle (decor interactable). Glade occluders for the slabs and the round rock removed (6 left: five stones, root arch).
- **Stag reach (radius 20) with the five stones solid: 63.1 % of the fight area at 0.7** (1.0: 78.7 %, 0.6: 34.2 %, 0.5: 25.5 %). The 80 % rule is NOT met with all five stones solid (two circles per base); one circle per stone measured 69.8 % earlier, two solid stones 83.4 %. Guards: `STAG_SHARE_MIN` 0.62 (`test_glade_layout.gd`), `MIN_SHARE` {1.0: 0.78, 0.7: 0.62, 0.6: 0.34, 0.5: 0.25}. The Stag reaches the middle, the spring point and a 12-point loop of radius 22 round (307,195) (it cannot pass north of the back stone: its base is 30 px from the edge); 5 of 16 straight charges from the middle leave the ring (guard 5). Entrance -> arch walkable. If the human wants 80 %, the options are smaller stone bases (one circle each) or a smaller Stag.
- **Occluder floor tightening, PARTLY DONE (the human: "when I walk behind objects it works, but some FLOOR painting is there"):** `tools/art/make_depth_occluders.py` now REFINES every occluder automatically (`cut_mask`: the floor colours of a 3 px ring round the polygon, a flood from the polygon edge through floor pixels with a leak guard (5 of 8 neighbours floor), parts under 12 px dropped, single pixels dropped, pinholes filled) and records `ground_share` per occluder. Review renders: `tools/art/preview_occluder_footprints.py` -> `docs/previews/occluder_footprints_<scene>.png` (top: before, bottom: after; magenta = occluder pixels; the glade "before" panel is drawn on the new ground). Tests: `tests/test_depth_occluders.py` (refined occluders <= 15 % floor-like pixels; no occluder pixel outside its polygon; the old checks).
  - **Tightened (refined, looked at):** glade: the five standing stones; forest: signpost, lantern post, both pedestals, east mossy rock; arena: all 14 (pillars, statue, altar, walls, rubble, slab).
  - **NOT tightened (hand polygons, `"refine": false`):** ALL 27 VILLAGE occluders (the dark painting's props share the floor colours: the refinement erased the middle tree trunk, the dummy, the barrels, most of the gate pillars, so it is off there; the previous 3 px `trim` is gone too, so village cut-outs now hold a little MORE floor than in the first version: e.g. the stump, barrels, slabs, pile and shrine rectangles). Forest: `root_gate_left/middle/right`, `mossy_stone` (brown roots on brown dirt). Glade: `root_arch`. Floor-like shares of these are printed by the test (up to 0.81 in the village; the metric overstates where the prop shares the floor colours).
  - **How to continue:** draw finer hand polygons along the silhouettes for the village props (start with the ones the hero walks behind: gate pillars, dummy, lamp post (already tight), barrels, stump, pile, east tree, middle tree, shrine), or give the refinement per-occluder `keep` symbols (prop colours never treated as floor) and re-enable it; check each in `docs/previews/occluder_footprints_village.png` and with `tests/capture_depth_review.gd` (windowed, writes `art/build/arena_depth_*.png`, delete afterwards). After every regeneration run Godot's import.
- **Not re-verified in the windowed game after these two follow-ups:** the occluders (the earlier 27-spot capture predates the refinement) and the new glade ground with the hero walking in the ring.

## Playtest fixes: depth occluders, the soft actor shadow, solid stones / water / doors (2026-10-22, NOT committed)

Claude Code (temporary override for presentation/art). Branch `agent/game/chapter1-dev`. The human's walking-mode playtest: (A) "I can walk behind the gate, and the other objects I can walk behind should work like that too", (B) "fix the shadow on the character to match our game", (C) "why can I walk in this stone and water and on the door too". See `docs/architecture.md` "Scenes and exploration mode" (depth occluders, shadow) and the arena notes.
- **Depth occluders (A):** the tall painted props are cut out of each ground and drawn again over actors whose feet are north of the prop's base. Hand-authored table `presentation/common/depth_occluders.json` (per scene: ground, polygon in ground pixels, `base_y`, optional `trim` (drops the flat ground left at a rough polygon's edge), `hide_when`); `tools/art/make_depth_occluders.py` (reproducible; `--preview DIR` writes an authoring check image, `--out DIR` for the tests) writes `presentation/common/occluders/<scene>_occluders.png` (atlas, hard alpha, the ground's own palette pixels) + `.json`; `presentation/common/depth_occluders.gd` loads them and puts them into the scenes' y-sorted draw lists with sort key `base_y - 0.5` (explore_scene.gd `drawables()`, arena.gd `_draw()` at the ground's 0.92 modulate). **Run Godot's import after regenerating** (the game loads the imported texture; a stale import shows misplaced pieces). 60 occluders: village 27 (gate left pillar, gate lintel, gate door leaf + right pillar, middle tree + its lantern, stump, forge, anvil, tool bench, training dummy, smithy barrel, shelf, house front, house side, east tree trunk, the two slabs below the house, two west barrels, the tilted west slab, the red rubble, the shrine, the lamp post and its lantern, the south-east pile in three parts (back rock, barrels + crate, right rocks), the east stone pillar); forest 9 (the root gate in three parts: left roots, the door middle (hidden while the gate is open, so the hero walks through the gap), right roots; both lantern pedestals, the signpost, the lantern post, the mossy stone, the east mossy rock); glade 10 (the five standing stones, the three slabs, the round rock, the root arch without its dark opening); arena 14 (the statue, NW lantern pillar, the two NE pillars, four south pillars, the SE slab, the altar, the two broken south walls, the two rubble piles). Not done: tree canopies at the scenes' edges (the colliders keep the hero south of every trunk base there, so nothing overlaps), the forest's lying logs and roots (too low to overlap the hero), the glade's thorn bushes (their polygons cut holes: they blend into the grass).
- **Shadow (B):** one routine for every actor, `presentation/common/actor_shadow.gd`: translucent ink (alpha 0.4; per scene `STRENGTH` village 0.38, forest 0.42, glade 0.4, arena 0.4), whole-pixel row spans of an ellipse 0.9 x the old radius (hero 10, boss 20, NPCs 10 x height / 34), y radius 0.3 of that, 2 px below the feet, a dithered (checkerboard on the world grid) outer ring. Replaces the opaque ink ellipse in `explore_scene.gd _draw_item`, `arena.gd _draw_actor` and the review mocks `tests/capture_village_review.gd` / `capture_forest_review.gd` (not regenerated).
- **Colliders (C):** glade: ALL five standing stones solid (two circles along each painted base), the three lying slabs (three circles each) and the round rock, and the spring's WATER (`POND_*`: 22 circles of radius 11.9 inside the painted ellipse, 3 px inside the water's edge: the hero's feet stop on the shore); `WALKABLE_STONES_1X` replaced by `STANDING_STONES_1X`, `SPRING` 307,175, `CENTRE` 273,203 (the old one now touches the water), `pond_centres()`, `is_pond()`. Village: Edda's doorway is closed (no outline notch; `EDDA_DOOR` 435,150 is the door's feet, the knock spot `STAND_POINTS[&"edda_door"]` moved to 435,164 in front); the gate's door leaf is two circles across its painted width. Forest: both lantern pedestals two circles each (whole painted width); the root gate's row moved onto the painted base (y 105 at 0.6: the hero stops at y 117, right in front of the roots). Arena unchanged (no walkable holes found in the overlay).
- **The Stag (measured, NOT decided):** with every stone, slab and the water solid, a radius-20 body (`GladeLayout.STAG_RADIUS`, the Colossus's size; the core's Stag does not exist yet) starting at `STAG_START` reaches **0.0 %** of the fight area (it is boxed in east of the ring); radius 16: 3.4 %, radius 14: 50.3 % (reaches the middle and both sides of the spring), radius 12: 56.3 %. **Nothing of radius 20 can go round the spring** (the back stone stands 5 px from the water and 30 px from the north edge; even radius 10 cannot pass south of it, between the water and the bottom slab). Other measured options: slabs walkable 42.3 % (r20), one circle per stone and no slabs 49.7 %, water walkable 63.1 %. At 1.0 the r20 share is 47.9 %, at 0.6 / 0.5 0.0 %. The 80 % rule is replaced by regression guards of these numbers (`test_glade_layout.gd` STAG_SHARE_MIN 0, RING_BODY_RADIUS 14 with >= 50 %; `test_glade_layout_scaled.gd` MIN_SHARE). **The human must decide** the Stag's body size (14 or less fights in the ring), a bigger ring, or walkable slabs/water before the Stag fight is built.
- **Debug keys:** non-F alternatives kept (1-4 jump, G gate, H debug overlay; title CONTROLS line `H/F1:DEBUG  1-4:JUMP  G:GATE`; the F1 overlay's gate line says `(F6/G)`).
- **Tests:** new `tests/core/test_prop_solidity.gd` (the audit: the real ExploreCore walks the hero at 20 painted objects' bases from 8 directions, dashing too; feet never inside, and within 12 px from some side; the door's knock spot and the gate's look spot are in front, the closed gate stops the hero at y >= 112 across the path), `tests/smoke_depth_occluders.gd` (atlases load; hero behind / in front of the glade back and front stones, the village gate pillar and dummy, the forest pedestal sorts before / after the occluder in the real scene; the gate door occluder follows the gate flag; a scene change lists only the new scene's occluders; the arena sorts the hero before a pillar, also after a restart; the shadow plan: whole-pixel rows, checkerboard ring, centred, offset, translucent, drawn before the sprite), `tests/test_depth_occluders.py` (committed atlases = the tool's output, hard alpha, palette colours, every pixel the ground's own); `test_glade_layout.gd` rewritten for the solid ring (stones and slabs solid and stopping the hero, the water solid and stopping him on the shore from every open side, the measured Stag guards), `test_glade_layout_scaled.gd` guards updated. `tests/run_tests.gd` takes an optional `TOTOY_TEST_FILTER` (file-name substring) for quick local runs. Collider overlays regenerated: `docs/previews/{village,forest,glade}_colliders_overlay.png`. Windowed review capture `tests/capture_depth_review.gd` (writes `art/build/arena_depth_*.png`; looked at and deleted).
- **Not judged:** whether the occluders' edges read right in motion everywhere (checked by eye at 24 spots), the shadow's strength per scene, whether the solid ring still allows a fun Stag fight.

## Chapter 1 step 1: scene manager, transitions, checkpoints, exploration mode (2026-10-22, NOT committed)

Claude Code (temporary override for presentation/art). Branch `agent/game/chapter1-dev`. The human can now walk Lanternfen, the forest route and the Stag glade and reach the Colossus fight. See `docs/architecture.md` "Scenes and exploration mode".
- **Core:** new `core/collision.gd` (the swept move, push-out, fits and clamp extracted from `game_core.gd`, which now calls it; `tests/core/test_collision.gd` compares it with a verbatim copy of the old code on 3000 random moves: identical); `core/scene_defs.gd` (scene graph: village, forest, glade, arena; entries, exit rectangles, checkpoints, NPCs, objects, colliders incl. NPC and village-chest circles); `core/explore_core.gd` (`ExploreCore(scene, entry, gate_open)`: the arena's `Player` fed only move + dash, so speed, dash and cooldown are the fight's; idle/walk/dash only; events `scene_exit` (once per entry, then the hero stops), `checkpoint`, `interact`, `gate_changed`; `at_checkpoint()` for CONTINUE; `set_gate_open()` for the debug key). `core/game_event.gd` gains the four event names.
- **Save:** `SaveProfile.scene_id`, `checkpoint_id`, `gate_open` (optional fields, `VERSION` still 1; old saves load with no progress; a checkpoint of another scene or an unknown scene is dropped), `record_scene()`, `has_progress()`, `reset_progress()`.
- **Presentation:** `presentation/explore/explore_scene.gd/.tscn` + `explore_hud.gd`: painted ground, camera clamped like the arena's, katana hero frames (idle/walk/dash, left mirrored), NPCs on their stand points with 4-frame idle loops turning to the hero within 56 px, the village chest (closed), the arena ground shadow under every person (NPC radius by height) and the per-scene ambient tint, y-sorted; scene-name toast, `[E] TALK` hint above the target (other kinds: OPEN, READ, KNOCK, LIGHT, LOOK), `...` bubble on E near an NPC, 0.3 s fade out + 0.3 s fade in on every change, TAB character menu (the loadout lives in a GameCore that is only stepped for equip requests; saved to the profile), F1 debug overlay (colliders, exits, checkpoints, entries, interact range), F2/F3/F4/F5 jump to village/forest/glade/arena, F6 root gate open/closed (toast `ROOT GATE OPEN`; the painting still shows the gate closed), ESC to the title. Reaching the glade's root arch (or F5) saves `arena` / `ruins_gate` and loads the existing fight. Bindings: `explore_interact` (E), `debug_scene_*`, `debug_toggle_gate`.
- **Title:** NEW GAME (village arrival, clears the chapter progress, keeps the record and loadout), CONTINUE (dim when nothing is saved; resumes the saved scene at its checkpoint with the gate flag; the arena opens the fight), BOSS FIGHT (the arena directly, as START did), CONTROLS (updated: Z X C aspects, E interact, TAB menu, F1/F2-F6), CREDITS, QUIT. The arena's victory/defeat screen still returns to the title.
- **Art:** `tools/art/import_chapter1_npc_sprites.py` writes the 86 approved frames of `art/reference/chapter1_characters_v2/npc_sprites_v2.png` (npc_<name>_<state>_right_<n>, obj_*) into `art/src` and `art/build/chapter1_npc_sprites_manifest.json`; validate/build/preview run (atlas 1024x4546, the gold/white/dark copies rebuilt at the same size). The forest chest is painted, so nothing is drawn over it; the training dummy and lanterns are painted.
- **Tests:** `tests/core/test_explore_core.gd` (17: speed, dash, no combat actions, entries/checkpoints free and outside exits, graph consistency, a planning bot crossing every exit on the real layouts, closed gate blocks the north exit, random walks never inside a collider or outside the world, walking into every prop, determinism, exit once, spawn-inside exit waits, checkpoints, continue, interact, NPC facing, solid NPCs, snapshot), `test_collision.gd`, 4 new `test_save.gd` tests; smokes `smoke_explore_scenes.gd` (loads, camera clamp, frames, NPCs, hint, bubble, debug, jumps, gate, fade, menu, checkpoint save + CONTINUE through the title, ESC) and `smoke_explore_bot.gd` (village -> forest -> blocked gate -> F6 -> glade -> forest north -> village -> forest -> glade -> arena, every change with the fade); `smoke_title.gd` updated. Walking bot helper `tests/explore_bot.gd`. Windowed capture `tests/capture_explore_game.gd` (writes `art/build/arena_explore_*.png`; looked at and deleted).
- **Not judged:** walking feel, collision feel along the painted edges, whether the NPC tint/shadow sit well in motion. Known: actors are not depth-sorted against painted tall props (the hero can stand "in front of" a walkable glade stone he is behind); the F6 gate has no visual; no dialogue yet (the bubble is a placeholder).

## Forest route at 0.6 and Stag glade at 0.7: the human's scales are the defaults (2026-10-22, NOT merged, NOT committed)

Claude Code (temporary override). The human chose forest **0.6** and glade **0.7** from `docs/previews/forest_scale_options.png` / `glade_scale_options.png` (kept as the record). Done like the village (`core/village_layout.gd`).
- **Ground:** `tools/art/make_forest_ground_from_reference.py` scales per scene by default (`Scene.scale`: forest 0.6, glade 0.7): `presentation/forest/forest_route_ground.png` is now **480x288**, `stag_glade_ground.png` **560x336** (byte-identical to the option files they replace). `--scale S` still writes `<name>_sNNN.png` (e.g. `--scale 1.0` -> `_s100`, the first 800x480 version). The option PNGs, the per-option renders (`docs/previews/scale_options/`), the `--scales` capture mode and `tools/art/make_forest_scale_sheet.py` were removed.
- **Layouts:** `SCALE` (0.6 / 0.7); the tables measured on the painting are now `*_1X` (`OUTLINE_1X`, `SOLIDS_1X`, `GATE_COLLIDERS_1X`, `ENTRY_RECT_1X`, ...); the plain constants (`SIZE`, `ENTRY_RECT`, `ENTRY_POINT`, `EXIT_RECT`, `EXIT_POINT`, `DEAD_END`, `GATE_FEET`, `SPAWNS`, `INTERACTABLES`, `CHECKPOINTS`; glade also `STAG_START`, `CENTRE`, `SPRING`, `FIGHT_AREA`) are the game-scale values rounded to whole pixels; `build()` / `build_with_gate()` / `boundary_centres()` / `is_gate()` default to `SCALE`; `build_scaled(s)` and the `*_scaled` functions give other scales. Hero, creature and Stag radii are not scaled. Positions: `docs/CHAPTER1_PLAN.md`.
- **Glade stones (to keep the 80 % rule at 0.7):** only **two** standing stones are solid now, the "2" rune stone at the back (432,207 at 1.0) and the right rune stone (518,231), radius 7.2 at 1.0 = **5.04** at 0.7 (was 8.0 = 5.6). The left rune stone, the plain standing stone and the front rune stone are walkable (`WALKABLE_STONES_1X`). Measured Stag (radius 20) share of the fight area at 0.7: five stones 68.9 %, all five at radius 5 69.8 %, four 74.2-74.5 %, three 78.7-78.8 %, **two 83.4 %**; moving the fight area did not reach 80 % with three stones either. Charges: 9 of 16 straight Stag runs from the spring leave the ring (>= 8 required); the gap between the two solid stones lets the Stag through. Visual cost: actors can stand on the three walkable stones' painted bases (no depth sort yet).
- **Tests:** `test_forest_layout.gd` / `test_glade_layout.gd` check the game-scale layouts (thresholds scaled; the glade's 80 % rule and the two-stone ring); `test_forest_layout_scaled.gd` / `test_glade_layout_scaled.gd` check that the plain constants equal the scaled `*_1X` values and the layouts at the other scales (forest 1.0 / 0.7 / 0.5; glade 1.0 / 0.6 / 0.5, Stag shares 91.8 / 78.6 / 70.1 % guarded).
- **Images regenerated** at the game scales with the arena shadow and the ambient tint: `forest_full_v1.png` (960x576), `glade_full_v1.png` (1120x672), `forest_view_{entrance,first_clearing,second_clearing,lantern_gate,dead_end_chest,north_exit}.png`, `glade_view_{entrance,ring,spring,arch}.png`, `forest_vs_target.png` / `glade_vs_target.png` (`tools/art/compare_forest_target.py` now compares at twice the game size), `forest_colliders_overlay.png` / `glade_colliders_overlay.png` (now 3x).

Verified: `python harness/checks/run_tests.py --worktree .` all suites pass. **Not judged:** the look at 0.6 (small detail coarser), whether walking over the three non-solid stones reads wrong in play, fight feel.

## Forest route and Stag glade: scale options for the human (2026-10-22, superseded: the human chose forest 0.6, glade 0.7, see above)

Claude Code (temporary override). The human: at 1.0 the hero looks tiny next to the painted trees, stones and props (as the village did; it moved to 0.7 with the hero 34 px and door/hero 1.15). The approved 1.0 files and layouts are unchanged (defaults); the options are separate files, waiting for the human's choice.
- **Ground:** `tools/art/make_forest_ground_from_reference.py --scale S` (default 1.0) converts at round(800 S) x round(480 S) with the same edits and pipeline; other scales write `presentation/forest/forest_route_ground_sNNN.png` / `stag_glade_ground_sNNN.png` (made: s070 560x336, s060 480x288, s050 400x240; deterministic, the 1.0 files byte-identical).
- **Layouts:** `core/forest_layout.gd` / `core/glade_layout.gd` `build_scaled(S)` (forest: `build_scaled(S, gate_open)`, `is_gate(o, S)`), `size_scaled`, `point_scaled` (rounded), `rect_scaled`, `outline_scaled`, `spawns_scaled`, `interactables_scaled`, `checkpoints_scaled`; every point, outline corner, trigger, collider radius, spacing and the glade `FIGHT_AREA` scale; NOT scaled: the hero radius, the creatures' body radii, `STAG_RADIUS` (20). `build_scaled(1.0)` == `build()`. The forest exit point moved to (646,14) in a 16 px tall trigger so it stays free at 0.5.
- **Tests:** new `tests/core/test_forest_layout_scaled.gd` (4) and `test_glade_layout_scaled.gd` (3) at 0.7 / 0.6 / 0.5: valid colliders, free points, forest gate closed = exit unreachable and everything else reachable, gate open = exit reachable, dead end sealed, nothing outside; glade entrance -> middle -> arch, the Stag reaches the middle.
- **Stag room** (share of the glade fight area, scaled with the scene, a radius-20 Stag reaches): 1.0 **82.6 %**, 0.7 **68.9 %**, 0.6 **59.5 %**, 0.5 **30.2 %**. The 80 % rule holds only at 1.0 (the Stag keeps its size while the ring shrinks); the scaled test only guards the measured values.
- **Measured** (1.0 px x S; hero 34 px): signpost 77 (2.26x hero at 1.0, 1.59 at 0.7, 1.36 at 0.6, 1.13 at 0.5), trunk width 72 (2.12 / 1.48 / 1.27 / 1.06), lantern pedestal 82 (2.41 / 1.69 / 1.45 / 1.21), chest 51 (1.50 / 1.05 / 0.90 / 0.75), standing stone 60 (1.76 / 1.24 / 1.06 / 0.88). World: 0.7 = 1.75 x 1.87 screens, 0.6 = 1.5 x 1.6, 0.5 = 1.25 x 1.33.
- **Images:** `docs/previews/forest_scale_options.png` (rows 1.0 / 0.7 / 0.6 / 0.5; the first clearing with the signpost, the second clearing with the pedestals) and `glade_scale_options.png` (the ring with the spring), 1x crops shown 4x with the numbers; made by `godot --path . --script res://tests/capture_forest_review.gd -- --scales` (crops and 2x stitches in `docs/previews/scale_options/`) and `tools/art/make_forest_scale_sheet.py`.
- **Recommendation:** forest **0.6** (signpost 1.36x, pedestal 1.45x, trunk 1.27x, near the village's door 1.15x; at 0.5 the whole route is 1.25 screens and the clearings run together, at 0.7 props still look big); glade **0.7** (stones 1.24x; at 0.6 the Stag reaches only 59.5 % of the fight area, at 0.7 68.9 %; to get back to 80 % at 0.7, make one standing stone walkable or shrink the stone colliders, the human's call). At 0.6 the second-clearing Boars are visible from the first clearing: spawn spacing may want a review once enemies move. **Not judged:** the look (the 0.5-0.6 conversions lose small detail, e.g. mushrooms and rune glyphs get coarser), feel in play.

## Forest route (S2+S3) and Stag glade (S4): painted ground, layouts, tests, review mocks (2026-10-22, NOT merged, NOT committed)

Claude Code (temporary override while Codex is out). Branch `agent/art/gemini-import`, uncommitted. Not wired: no scene manager exists. Same pipeline as the arena and the village. Positions: `docs/CHAPTER1_PLAN.md` (S2+S3 and S4 notes).
- **Ground:** new `tools/art/make_forest_ground_from_reference.py --scene forest|glade|all [--preview DIR]` (deterministic, hashed noise seeded by SEED) trims the screenshot frames, applies the functional edits at painting resolution, Lanczos to 800x480 (about 4 % horizontal squeeze, no crop), a midtone lift that leaves deep shadows alone (canopy stays dark, trail and clearings come up), contrast 1.08, saturation 0.94, the village's Lab snap and hue guards (no x/y/z/A) plus a cyan guard (runes, spring, gate sparks stay teal/water) and green guards (glow on grass does not turn grey stone or teal), the village's lone-pixel cleanup, palette check. Writes `presentation/forest/forest_route_ground.png` and `stag_glade_ground.png`.
- **Functional edits (forest only):** a short dead-end trail east past the second pedestal (a bent, width-matched copy of the painted trail at the left edge, fading in from the old dirt, cutting the fallen root, running above the chest and under the mossy rock, then narrowing and darkening into the undergrowth at about x 765, short of the right edge); the two pedestal windows are painted UNLIT (the puzzle lights them at runtime). Glade: nothing painted.
- **The forest exit is behind the lantern puzzle** (the human's decision, 2026-10-22): `EXIT_RECT` is the painted path behind the root gate at the top edge; `build()` (gate closed) keeps it out of reach, `build_with_gate(true)` opens it; the east trail is a sealed dead end with the chest (`DEAD_END` 740,324; extra undergrowth colliders at its end).
- **Layouts:** new `core/forest_layout.gd`, `core/glade_layout.gd` and shared `core/scene_bounds.gd` (edge-circle chain from a clockwise outline like the arena, no circles on world-border openings, circles shrink where a corner juts in, `is_free`). Forest: 109 edge + 12 prop + 7 gate circles, `is_gate()`, entry/exit triggers, 7 spawns, 5 interactables with stand points, 2 checkpoints. Glade: 94 edge + 5 standing-stone circles; entry, arch exit, Stag start, spring (decor), checkpoint, `FIGHT_AREA`.
- **Tests:** new `tests/core/test_forest_layout.gd` (10) and `test_glade_layout.gd` (7) with the flood-fill helper `tests/layout_flood.gd`. Forest: ids, radii, determinism, every point free, spawns apart, gate closed = exit unreachable while entry, pedestals, chest, gate front, spawns, checkpoints and the dead end are reachable; gate open = exit reachable; the right edge sealed (nothing reachable past x 770); nothing reachable outside the outline. Glade: entrance -> middle -> arch; the Stag (radius 20 = `Tuning.BOSS_RADIUS`; the core Stag does not exist) reaches 82.6 % of the 300x200 fight area (79.7 % with radius 22), >= 3 ring gaps wide enough, 8 of 16 straight charges from the spring leave the ring (exactly at the threshold).
- **Review images** (`docs/previews/`): `forest_colliders_overlay.png`, `glade_colliders_overlay.png` (headless `tests/capture_forest_colliders.gd`); `forest_full_v1.png`, `glade_full_v1.png` (9 camera views stitched, 2x, hero + creatures from the chapter 1 reference sheets), `forest_view_{entrance,first_clearing,second_clearing,lantern_gate,dead_end_chest,north_exit}.png`, `glade_view_{entrance,ring,spring,arch}.png` (1x) from the windowed, standalone `tests/capture_forest_review.gd`; `forest_vs_target.png`, `glade_vs_target.png` (`tools/art/compare_forest_target.py`).
- **Actors in painted scenes (for the real scene renderer):** the mock draws every actor on the arena's ground shadow (`arena.gd` `_draw_actor`: opaque ink ellipse, x radius r, y radius 0.3 r, 2 px below the feet; hero 10, creatures scaled: mossling 7, boar 14, glowmoth 5, Stag 18) and multiplies the sprites by a per-scene ambient tint (forest `Color(0.9, 0.94, 0.88)`, glade `Color(0.88, 0.95, 0.94)`). Without them the hero read as pasted on (the human's review). The real forest/glade/village renderer should do the same: that shadow plus one ambient tint constant per scene.

Verified: `python harness/checks/run_tests.py --worktree .` all suites pass. **Not judged:** whether the look is close enough (the converted dirt reads paler and pinker than the painting; the spring reads larger and paler), prop scale versus the hero, the strength of the tint, collision feel in play. The hero is drawn over painted props he stands north of (no depth sort, as in the arena).

## Echo Step, Stone Ward, Sprint wired into presentation; scrolling aspect picker; atlas copies built offline (2026-10-21, NOT merged, NOT committed)

Claude Code (temporary override while Codex is out). Branch `agent/art/gemini-import`, uncommitted. No `core/` change. Details: `docs/architecture.md` ("Echo Step, Stone Ward, Sprint", implemented block).
- **Picker (the human's playtest: Sprint/Echo/Ward were unreachable):** `character_menu.gd` shows 5 whole rows of the 8 aspects and scrolls (`picker_scroll`, `PICKER_VISIBLE_ROWS`): arrows/WASD keep the highlight in view, the mouse wheel scrolls by rows and pulls the highlight along, a thin scroll bar with up/down arrowheads shows when rows are hidden, rows are never cut. Descriptions for the three new aspects from `core/tuning.gd`.
- **HUD:** lit icon loops `ui_aspect_<sprint|echo_step|stone_ward>_lit_1..4` while running (the ward's loop speeds up with `stored`), run ring + seconds left for all three, a teal stored-damage ring (radius 13, stored / 60) on the ward, tooltips `BUFF 3 S` / `RECALL 2 S` / `GUARD 1 S`.
- **Effects** (`presentation/arena/ward_echo_sprint_effects.gd` timing/names, `arena.gd` draws through testable plans): Sprint aura per hero frame, 3 afterimages from the real past positions (9 ticks apart, buffer capped at 28, cleared on end/recall/restart), speed lines, dust, wind, start/end bursts, walk cycle x `move_speed_mult`; Echo Step placement burst, anchor loop then countdown (y-sorted), recall vanish + trail tiles (h/d/v family + rotation) + comet head + arrival (hero hidden for arrive frame 1), i-frame shield (per-frame outline, else bubble), camera snaps (no smoothing), smear buffers cleared, fade on death; Stone Ward poses `<set>_ward_raise/hold/drop` for all three weapons, barrier / absorb flash / stored glow (thirds of the cap), block spark, release shockwave (scale = radius / 64) and crack decal on the floor, the release hit drawn as a heavy skill hit (no swing sound). Ward frames borrow their idle frame's per-frame overlays (`ArenaAnimation.overlay_frame`). Audio reuses cues.
- **Startup stall fix:** `tools/art/build_art.py` writes `art/build/sprites_gold.png`, `sprites_white.png`, `sprites_dark.png` (the arena's old runtime recolours, same rules; the validator skips the white one); `arena.gd` loads them (runtime recolour kept only as a fallback, `Arena.recolour_atlas`). `_ready` (instantiate + add_child): headless 1000-1045 ms -> 294-312 ms; windowed first run 1434 -> 740 ms, later runs 1100-1145 -> 310-370 ms. `tests/smoke_variant_atlases.gd` compares the built copies with the runtime recolour pixel for pixel (0 differences).
- **Tests:** new `tests/smoke_ward_echo_sprint_presentation.gd` (`-- --capture` saves `art/build/arena_wes_*.png`), `smoke_variant_atlases.gd`; `smoke_animation.gd` (ward frames for every set in the real loop, all overlays exist, the faster walk cycle), `smoke_character_menu.gd` (`picker_scroll`: 8th aspect by keyboard, wheel + click, the new three slotted, descriptions), `smoke_aspects_presentation.gd` (ward frames borrow the glow). New windowed `tests/capture_ward_echo_sprint_game.gd` plays the real arena with key events (TAB, arrows, ENTER, Z/X/C) and saves `art/build/arena_game_*.png`.

Verified: see the final harness run in this session's report; windowed captures (smoke + real game loop) looked at and deleted. **Not judged:** feel, readability in a busy fight, the sounds (reused cues), whether the 64 px ring is too busy over the boss's telegraphs.

## Lanternfen village at scale 0.7 (characters looked tiny), actor shadows + ambient tint in the mock (2026-10-22, NOT merged, NOT committed)

Claude Code (temporary override). The human compared the options on `docs/previews/village_scale_options.png` (kept as the record: current 1.0, the painting converted at 0.8 / 0.7 / 0.6, characters nearest 1.5x / 2x) and chose **0.7**.
- **Ground:** `tools/art/make_village_ground_from_reference.py` has `--scale S`, default 0.7 -> `presentation/village/village_ground.png` is now **571x336** (deterministic; any other scale writes `village_ground_sNNN.png`, e.g. `--scale 1.0` -> `_s100` = the first 816x480 version). Door/hero 1.15 (door/NPC 1.26), gate opening/hero 1.65; the conversion keeps about 54 % of the 1.0 colour edges (runes, lantern and window glows still read; bench tools and wood grain become 1-2 px marks). The 0.8 / 0.6 PNGs, the per-option renders and their capture/sheet scripts were removed.
- **Layout (`core/village_layout.gd`):** `SCALE = 0.7`; the plain constants are the game's values: `VILLAGE_SIZE` 571x336, `ARRIVAL_SPAWN` (120,199), `GATE` (117,183), `EXIT_FOREST` (567,218) +/- 18, `RETURN_SPAWN` (546,218), `TRAINING_DUMMY` (328,148), `STAND_POINTS` mira (144,206), tovan (316,129), edda (452,165), edda_door (435,155), villager_elder (172,286), villager_child (253,210), villager_worker (337,235), chest (112,246). `build()` / `boundary_circles()` are the 0.7 colliders (269: 220 edge + 49 props). The measuring tables are `*_1X` (816x480); `build_scaled(s)`, `village_size_scaled`, `point_scaled` (rounded), `stand_points_scaled`, `boundary_scaled` build any scale (player radius never scaled).
- **Tests:** `tests/core/test_village_layout.gd` (5) now checks the 0.7 default (outside points and the dummy front scaled); `test_village_layout_scaled.gd` (5): the constants equal `point_scaled(*_1X, 0.7)` and `build() == build_scaled(0.7)`, plus validity / free points / reachability / sealed edge at 1.0, 0.8 and 0.6.
- **Mock look (the human: the hero did not blend in):** `tests/capture_village_review.gd` draws every person (hero and NPCs, not the chest) on the arena's actor shadow, copied from `presentation/arena/arena.gd` `_draw_actor` (opaque ink `0` 32-point ellipse, x radius r, y radius 0.3 r, 2 px below the feet; hero r 10, NPCs r = 10 x their height / 34), and modulates the people by `AMBIENT = Color(0.93, 0.89, 0.84)` (a few percent darker and warmer, the dusk light; the ground is not tinted). **The real village scene renderer should do the same: the arena shadow under every actor plus a per-scene ambient tint constant on the actors** (note the modulate makes off-palette shades at runtime, as any modulate does).
- **Regenerated and looked at:** `docs/previews/village_colliders_overlay.png` (0.7, first time at this scale: every circle sits on its painted thing, gate opening and door notch open), `village_full_v1.png`, `village_view_{gate,forge_yard,house,crossroads}.png`, `village_vs_target.png`.

## Lanternfen village (S1) ground and colliders from the owner's painting, review stage (2026-10-21, NOT merged, NOT committed)

**Superseded sizes:** the numbers in this entry are the first 816x480 version; the game now uses scale 0.7 (571x336, see the entry above). They live on as the `*_1X` tables in `core/village_layout.gd`.

Claude Code (temporary override while Codex is out). Branch `agent/art/gemini-import`, uncommitted. Review stage only: nothing is wired into the game (there is no scene manager yet). Target: `art/reference/lanternfen_village_target.png` (837x496, kept). Only NEW files; no existing `core/`, `presentation/arena/`, `art/src`, `art/build` or existing test was touched.
- **Ground:** new `tools/art/make_village_ground_from_reference.py` (deterministic, the arena pipeline): trims the grey screenshot frame (x 5..827, y 5..487) and fills its rounded corners from the painting, Lanczos to **816x480**, grade (brightness 1.08, contrast 1.05, saturation 0.95), Lab snap (lightness x2) to Totoy 36 without x/y/z/A with hue guards (green pixels pay extra outside grass/stone/teal and for the ink; warm brown pixels pay extra for grass/teal/water/lilac; yellow-orange light may not become grass at all; slate sky pixels pay extra for the water blues), lone-pixel cleanup that keeps cream/skin_3/skin_2/teal_2 (glows and runes), palette check. Writes `presentation/village/village_ground.png`. Brightness 1.15 was tried (the sky turned teal, the path pink); 1.0 left the path almost all reddish dirt_3.
- **Warm light without gold:** the lantern windows, house windows and forge fire land on cream / skin_3 / skin_2 / dirt_6 and still read as warm light on the dark greens; without the warm-light guard they turned yellow-green (grass_6). The forge fire is peach rather than the painting's orange-red (the palette's orange and gold are the reserved combat colours). Nothing was added to the palette.
- **Layout (`core/village_layout.gd`, new):** `VILLAGE_SIZE` 816x480 (about 2.5 x 2.7 camera views); `ARRIVAL_SPAWN` (172,284) just inside the rune gate, `GATE` (167,262) the opening between the left rune pillar and the closed door leaf; `EXIT_FOREST` (810,312) +/- 26 px on the east road (the dirt road continuing off the right edge), `RETURN_SPAWN` (780,312); `STAND_POINTS`: mira (206,294) by the gate, tovan (452,184) at the anvil, edda (646,236) beside her door, edda_door (621,222) the doorway, villager_elder (246,408) by the shrine, villager_child (362,300) on the crossroads, villager_worker (482,336) by the crates, chest (160,352) on the west lawn; `TRAINING_DUMMY` (468,212) (solid). `build() -> Array[Obstacle]` like `arena_layout.gd`: a `BOUNDARY` outline of the clearing (gate opening, forge yard, house front with a doorway notch, east road out of the map, south bushes, the south path closed at y 470, the low south-west wall, the west lawn) with radius-20 circles every <= 12 px outside it; circles near inward turns shrink to fit or are dropped so they never bulge into the clearing (234 edge circles), plus 49 `SOLIDS` on the gate pillars/door, the middle and east tree trunks, bench, stump, forge, anvil, workbench, training post, barrels, shelf, house walls, two stone slabs, the tilted slab, red rubble, shrine, lamp post, the south-east rubble/barrel/crate pile and the standing pillar. All `visual_id` empty (painted).
- **Captures:** `tests/capture_village_colliders.gd` (headless) writes `docs/previews/village_colliders_overlay.png`; `tests/capture_village_review.gd` (windowed, standalone: loads the ground PNG, `npc_sprites_v2.png` and `art/build/sprites/hero2_idle_right_1.png` with `Image.load_from_file`, a 320x180 camera clamped to the village) writes `village_full_v1.png` (2x, 9 views stitched, people at their points, hero at the gate) and `village_view_{gate,forge_yard,house,crossroads}.png` (1x); `tools/art/compare_village_target.py` writes `village_vs_target.png`.
- **Test:** new `tests/core/test_village_layout.gd` (5 tests): unique ids, positive radii, props inside the village; spawns, gate, exit and stand points clear of every collider by the player radius; a 2 px grid flood fill for a hero-size circle reaches the gate, the exit, the return spawn, every stand point and the front of the dummy from the arrival spawn; the forest edge is sealed (11 points in the forest, behind the gate, in the house, behind the forge, the south path end, the dummy are unreachable); `build()` deterministic.

Verified: `python harness/checks/run_tests.py --worktree .` all suites pass (Python tests, import, 292 core tests incl. the 5 new village tests, every smoke); both capture scripts ran (overlay headless, review windowed) and every image was looked at. **Not judged:** whether the look is close enough (the human approves); the characters look small next to the painted buildings (the house door is about 1.5x a character); the obj_dummy / lantern sprites were not drawn in the mock because the painting already has them (only the chest sprite is drawn); the south path is closed (could become a second exit); collision feel in play.

## Sprint, Echo Step, Stone Ward aspects in core (2026-10-21, NOT merged, NOT committed)

Core only (Claude Code), branch `agent/art/gemini-import`, uncommitted; no `art/`, `tools/`, `presentation/` or smoke-test change (another agent was importing their art at the same time). Human-approved design; every number a first guess. Details and the presentation to-do list: `docs/architecture.md` ("Echo Step, Stone Ward, Sprint").
- **Aspects:** `Aspects.ALL` now has 8 (`... phantom_cut, sprint, echo_step, stone_ward`); default slots and old saves unchanged. New `Aspects.is_free_action(id)` (phantom_cut, sprint, echo_step).
- **Sprint** (`buff`, 20 Edge, cd 720 from the activation, 180 ticks): `Player.move_speed_mult()` x2, so walking and every walking-speed move (swing slow-walk, parry recovery, Moon Cleave hold, ward) doubles; dash/skill motions unchanged. Free action like Phantom Cut; no refresh; ends expired/death. Events `sprint_started/ended`.
- **Echo Step** (`skill`, free action, 25 Edge, cd 840 from the placement = the press): places an anchor (new `core/echo.gd`, `GameCore.echoes`, `EchoSnapshot`) where the player stands after the tick's movement (via `arena_point`); 120 ticks later an instant teleport back (boss on the spot: nearest free spot via `_free_spot`), cancels walk/swing/dash/skill (a ward releases first), never a barrage/coil (waits, at most 58 ticks), 12 i-frames from the arrival. One echo at a time; death removes it. Events `echo_placed/recall/expired`.
- **Stone Ward** (`skill`, 30 Edge, cd 720 from the activation): new player state `ward` for 60 ticks from idle/walk/swing recovery; 0.3x movement, facing locked, no dash/attack/parry/skill/weapon active/equip. `Player.take_damage` blocks every hit while warding (no damage, hurt state, combo reset or i-frames; gold hits are not parried) and stores it (cap 60); the telegraph is used up. On the 61st tick a 64 px shockwave: boss hit for (8 + stored) x damage mult under the skill hit rules (armored x0.25 + posture 12 + stored/2 + 10 Edge; counter x4, no Edge change). Death: no release. Events `ward_raised/blocked/released`.
- **Weapon active is refused while the ward is up** (a new rule for the new state only).
- Files: `core/aspects.gd`, `core/echo.gd` (new), `core/player.gd`, `core/game_core.gd`, `core/snapshots.gd`, `core/game_event.gd`, `core/tuning.gd` (new `SPRINT_*`, `ECHO_STEP_*`, `STONE_WARD_*`; existing numbers unchanged). Tests: new `tests/core/test_sprint.gd` (7), `test_echo_step.gd` (12, incl. determinism and a 3000-tick soak on two seeds with all 8 aspects that also checks props/clearing), `test_stone_ward.gd` (9); `test_aspects.gd`: the one assertion `Aspects.ALL.size() == 5` became 8.

Verified: `python harness/checks/run_tests.py --worktree .` all suites pass (Python tests, import, 287 core tests, every smoke incl. the character menu with 8 aspects; the other agent's new aspect icons were already in `sprites.json`). 12 mutations of the new rules (sprint speed/duration, echo i-frames, recall timing, waiting for barrage/coil, boss-on-anchor free spot, store cap, telegraph used up on a block, release radius, ward movement, release on death, counter rule) were each killed by the new tests and restored byte-identically (sha256 checked). **Not judged:** feel, balance, readability; presentation draws nothing for the three yet (no `ward` pose, no sprint/echo/ward effects).

## Arena looks like the owner's target painting; colliders on the painted ruins (2026-10-21, NOT merged, NOT committed)

Claude Code (temporary override while Codex is out). Branch `agent/art/gemini-import`, uncommitted. Target: `art/reference/arena_target_look.png` (kept for traceability).
- **Ground:** new `tools/art/make_arena_ground_from_reference.py` (deterministic) trims the screenshot border, resizes to 800x480 (Lanczos), grades mildly (contrast 1.05, saturation 0.95), snaps every pixel in Lab (lightness x2) to Totoy 36 without the reserved x/y/z/A (the violet ink and dirt_1 cost extra for green-dominant pixels so the forest stays green), then a lone-pixel cleanup that keeps the rune glow colours. No dither (it put checker noise on the flagstones); a median pre-filter was tried and dropped (it erased stone joints and rune glyphs). Writes `presentation/arena/arena_ground.png` with a palette check. The old tile-laying `tools/art/make_arena_ground.py` is deleted (in git history with the old png).
- **Props:** everything is painted, so `presentation/arena/arena_decor.gd` `PIECES` is now empty and every obstacle has an empty `visual_id` (nothing drawn twice). Tall props were NOT cut into depth-sorted sprites (the hero cannot reach the statue's upper part or the tree canopies, and cutting clean masks out of a converted painting was not cheap); the hero is drawn over the painted pillars/altar when standing just south of them.
- **Colliders (`core/arena_layout.gd`):** `BOUNDARY` = the clearing's outline (plaza inside the ruined walls, the west wall gap, the east gap and dirt path); a chain of radius-36 circles every <= 24 px sits outside it (90 circles) so the forest and the outline walls cannot be entered. ARENA_SIZE, ARENA_MARGIN and the camera are unchanged. `SOLIDS` (40) sit on the painted statue shrine, its two chests, pillars, fallen columns, rubble piles and broken south walls; `ALTAR` has 4 colliders along its base. Ring and platform are open. Placed by looking at `docs/previews/arena_colliders_overlay.png` (`tests/capture_arena_colliders.gd`, headless).
- **Tests:** `tests/core/test_obstacles.gd`: the altar test became "props are colliders on the painted ground" (no visuals, altar blocked along its width); new: the forest edge closes the clearing (16 directions), the ring and platform fit the boss everywhere, boss charges at four edge spots stay in the clearing and out of props; the 2400-tick soak also asserts nobody leaves the clearing. `test_chain_scythe.gd` / `test_lightning_barrage.gd`: only the six wall/corner boss spots of the 11-spot lists moved to the new clearing edges (the old ones are in the forest now). `tests/smoke_arena.gd` unchanged. `tests/smoke_boss_attacks.gd` and `smoke_weapon_buff_presentation.gd` placed their fixtures at y 100..110 near the old north-west corner, which is now forest edge and props (the bodies got pushed and the beam/slash alignment checks failed): only those fixture positions moved into the open plaza (y 230..240).
- **Review images:** `docs/previews/arena_full_v2.png` (9 real camera views stitched, 2x, no HUD/hero/boss), `arena_view_{plaza,statue,altar,forest_west,forest_east}.png` (1x, hero standing), `arena_vs_target.png` (`tools/art/compare_arena_target.py`), `arena_colliders_overlay.png`. Windowed capture: `tests/capture_arena_review.gd`.

Verified: `python harness/checks/run_tests.py --worktree .` all suites pass (Python tests, import, 259 core tests incl. the soak, determinism, scythe drag and barrage spots, every smoke). **Not judged:** whether the look is close enough (the human approves); the game draws the ground at 0.92 brightness (`arena.gd`, unchanged), so it reads darker than the painting; the collision feel in play (only checked in tests and on the overlay).

## Aspects, Spirit Lantern and Phantom Cut wired into presentation (2026-10-21, NOT merged, NOT committed)

Done by Claude Code while Codex is out (temporary override: Claude may edit `presentation/` and `art/`); no `core/` change. Branch `agent/art/gemini-import`, uncommitted. Details: `docs/architecture.md` ("Aspects, Spirit Lantern, Phantom Cut", Presentation).
- **HUD:** Z/X/C draw from `hud.aspect_slots` (icon per aspect, cost, cooldown ring + seconds, run ring; Phantom Cut shows its seconds left while it runs; the lantern slot burns `ui_aspect_spirit_lantern_lit_*` while a lantern stands; the retaliation ring follows Breaking Edge's slot; tooltip uses the slot's aspect).
- **Character menu:** ENTER/click on an Aspect slot opens a picker with all five aspects (icon, name, cost, key badge + tick on slotted ones); equipping is one core step (`aspect_equip`), `EQUIPPED!` or `NOT NOW` (`ACTIVE RUNNING` / `TRY WHEN IDLE`), swaps done by the core, ESC closes only the picker. Descriptions for the two new aspects with the tuning numbers; tags follow the slots. INVENTORY lists the aspects in the second row (view-only).
- **Save:** menu equips write `weapon_id` and `equipped_aspects` to the profile (only when started from the title); `core.apply_profile` on load and restart.
- **Effects:** new `presentation/arena/aspect_effects.gd`; `arena.gd` draws the lantern pool (under actors), the prop (y-sorted, just in front of the hero standing on it), pulse rings, motes/sparks only inside, fade on expiry; Phantom start/end bursts, the glow overlay on every covered hero frame, the echo-pending marker, ghost + arc 8 px ahead and a spark on the boss per echo. The echo's `attack_hit` triggers none of the real-hit effects/sound/shake; it flashes the boss 2 ticks. Audio reuses cues (listed in the architecture doc). `animation.gd`: the lantern pose uses `attack3` frames over the lantern's own phase lengths.
- Tests: new `tests/smoke_aspects_presentation.gd`; `tests/smoke_character_menu.gd` extended (picker, refusals, inventory aspects, save round trip on a temp `TOTOY_SAVE_PATH`). The title Controls page is unchanged (Z/X/C stay the aspect keys).

Verified: see the check run noted below this list. Windowed captures (both smokes with `-- --capture`, about 50 PNGs, deleted after review) of the lantern placement, idle, pulse with the hero inside and outside, replace, fade; Phantom start/glow/echo/end for the katana, dagger and scythe plus glow showcases walking and swinging both ways in open ground; the HUD with the new icons and rings; the tooltip; the menu picker, its NOT NOW, the inventory aspect card. Fixed from them: the lantern vanished behind the hero's legs right after placement (now sorted in front on the same ground row). **Seen but not changed (existing):** during echoes on a boss in contact, the boss's white hit flash and its body cover most of the hero, ghost and glow (the y-sort of hero vs boss at the same ground row and the existing 6-tick flash of the real hit). **Not judged:** feel and readability in motion, the sound choices, whether the 5 s glow reads as a buff rather than noise, whether the `attack3` slam frames read as "placing a lantern" (no dedicated pose art exists), balance.

## Spirit Lantern + Phantom Cut art v2 imported; sprite atlas widened (2026-10-21, NOT merged, NOT committed, NOT wired)

Claude Code (temporary override while Codex is out), art and tools only: no `core/`, `tests/`, `presentation/*.gd` or `docs/architecture.md` change. The human's review changes are in: the light pool covers the gameplay radius of about 44 px (rx 44 / ry 20, 96x48); Phantom Cut is a 5 s buff in which every attack echoes, so there is a glow overlay for every animated frame of all three weapons (6 phases), a start burst 5, an end fade 4, and ghosts and arcs for the dagger (4 swings) and scythe (3; the recoloured `fx_scythe_arc_*`). `tools/art/make_aspect_lantern_phantom_art.py` (v2, deterministic) re-renders `art/reference/aspects_lantern_phantom/` (v1 moved to `v1/`; README lists every sprite and the glow naming rule `fx_phantom_glow_<hero frame>_<phase>`). The new `tools/art/import_lantern_phantom_sprites.py` writes 940 sources (lantern 44, glow 792, other phantom 98, icons 6) and `art/build/lantern_phantom_sprites_manifest.json`.
- **Atlas:** `build_art.py` `SPRITE_ATLAS_WIDTH` 256 -> 512 (fails with a clear message over 8192); sprites.png is now 512x6388 (was 256x8126). No presentation code or smoke test assumed the atlas size (all read `sprites.json`).
- **Contact sheet:** it grew past Godot's Image pixel limit (import ERROR), so `preview_art.py` now writes pages of at most 32000 px: `contact_sheet.png`, `contact_sheet_2.png` ... `_7.png` (`validate_art.py` skips `contact_sheet*`).
- Verified: validate (1780 sources), build, preview, 57 Python tests, Godot import (exit 0, no errors or warnings), `smoke_project`, `smoke_animation`, `smoke_effects`, `smoke_arena` pass; generator + importer + build run twice give identical files. Core tests not run (another agent is working in core). **Not judged:** looks and feel (see the README). Next: wiring in presentation.

## Equippable aspects, Spirit Lantern, Phantom Cut in core (2026-10-21, NOT merged, NOT committed)

Core only (Claude Code), branch `agent/art/gemini-import`, uncommitted; no `art/`, `tools/`, `presentation/` or smoke-test change (another agent was importing art at the same time). Human-approved design:
- **Aspects:** new `core/aspects.gd` (ids, names, kind skill/buff, Edge cost, cooldown, duration; `ALL` = breaking_edge, gale_cut, moon_cleave, spirit_lantern, phantom_cut). `Player.equipped_aspects` (default = the old Z/X/C set) and `skill_pressed N` uses slot N. New `InputFrame.aspect_equip` + `aspect_equip_slot` equips by id (swap with the slot that already holds it), weapon-equip rules (idle/walk only, not while a weapon buff/form runs; Phantom Cut and lanterns are no blockers), no lockout, event `aspect_equipped`. Cooldowns are per aspect (`Player.aspect_cooldowns`); `skill_cooldowns` is now a read-only per-slot view. Save: `SaveProfile.equipped_aspects` (old saves load the defaults); `GameCore.apply_profile(profile)` starts a fight with the saved weapon and aspects (presentation does not call it yet).
- **Spirit Lantern:** skill action (30 Edge on the press, windup 10 / active 1 / recovery 8); places a lantern at the feet on the first active tick; 300 ticks, 5 pulses every 60 (the last on its final tick), each +6 HP and +8 Edge (capped) for the player within 44 px (centre, inclusive); boss unaffected; one per player (replaced), removed on death; cooldown 900 from the placement (an interrupted windup spends no cooldown, the Edge is lost like every skill). New `core/lantern.gd`, `GameCore.lanterns`, `LanternSnapshot`, events `lantern_placed/pulse/expired`.
- **Phantom Cut:** free-action buff (40 Edge, cooldown 1200 from the activation, 300 ticks, no refresh; not in dead/barrage/coil). Every connecting normal swing queues an echo landing 14 ticks later on the boss wherever it is: 0.6 x the swing's base damage under the armor/counter rules (no Edge bonus, no Edge gain), posture x0.6, no combo/finisher/lightning effects; queued echoes land after expiry; boss or player death drops them. Events `phantom_cut_started/ended`, `phantom_echo` plus `attack_hit` with `echo` true (no `combo_index`). Snapshot `phantom_ticks_left`, `phantom_pending_echoes`.
- Files: `core/aspects.gd`, `core/lantern.gd` (new), `core/player.gd`, `game_core.gd`, `snapshots.gd`, `input_frame.gd`, `game_event.gd`, `save_profile.gd`, `tuning.gd` (new `SPIRIT_LANTERN_*`, `PHANTOM_CUT_*`; existing numbers unchanged). Tests: new `tests/core/test_aspects.gd` (11), `test_spirit_lantern.gd` (12), `test_phantom_cut.gd` (16, incl. determinism and a 3000-tick soak on two seeds); no existing test was changed (`skill_cooldowns` stays readable per slot). Interface and the presentation to-do list: `docs/architecture.md` ("Aspects, Spirit Lantern, Phantom Cut").

Verified: core tests 256, 0 failed; `python harness/checks/run_tests.py --worktree .` all suites green, every smoke test included (none needed a change: the HUD's `skill_cooldown_ticks` keeps its shape). Ten mutations, each caught by the new tests and restored byte-identical (echo one tick early, echo gains Edge, Phantom Cut refreshable, lantern radius 1 px short, heal not clamped, lantern survives death, lantern cooldown on the press, equip without the swap, re-slotting resets the cooldown, equip while busy). **Not judged:** whether the numbers feel right (all first guesses: lantern heal 30 HP over 5 s if standing in it; Phantom Cut roughly +60% swing damage for 5 s), whether a 44 px light reads as "big" on screen, and whether the echo delay of 14 ticks reads as a phantom rather than lag. Presentation is not done: the HUD still hard-codes the three default aspect names/icons per slot index, the menu cannot equip aspects yet, and nothing draws lanterns or echoes.

## Character menu, equip by id, shared pop-up frame (2026-10-21, NOT merged, NOT committed)

Done by Claude Code while Codex is out (temporary override: Claude may edit `presentation/` and `art/`), plus a small core change the human asked for. Branch `agent/art/gemini-import`, uncommitted. Built to the approved mockups (`docs/previews/character_menu_*.png`, `tools/art/make_character_menu_mockup.py`) with the human's changes:
- **Core:** the Q cycle is gone. `InputFrame.weapon_equip` (a weapon id, empty = none) equips exactly that weapon in `Player.try_weapon_equip` under the unchanged swap rules (idle/walk only, not while an active runs, 20-tick lockout, combo reset, `weapon_swapped`, per-weapon cooldowns kept). The current weapon, an unknown id or empty: no-op (no lockout, no event). `weapon_swap_pressed` was removed; the core tests that used it (`test_dual_dagger.gd`, `test_chain_scythe.gd`, `test_lightning_barrage.gd`) now send equip requests for `Weapons.next(current)`, so they still cover the old sequences. New `tests/core/test_weapon_equip.gd` (7 tests).
- **Character menu** (`presentation/arena/character_menu.gd`): TAB (gamepad Back) opens/closes, ESC closes (never goes to the title while open), Q/E or a tab click switch STATS/INVENTORY, arrows/WASD move, ENTER/click select (STATS) or equip (INVENTORY), hover shows descriptions. The world is frozen while it is open (no core steps; not during a cut-in or on the result screen; restart closes it). STATS: Totoy holding the equipped weapon, WEAPON slot, three ASPECT slots, 13 stat lines, description box; INVENTORY: 6x3 grid with the three weapons, `E` on the equipped one, detail card. Every number comes from `core/tuning.gd` / `core/weapons.gd` with the mockup's formulas; the weapon block follows the equipped weapon. An equip is one core step with `weapon_equip`; the card shows `EQUIPPED!` or `NOT NOW` + `TRY WHEN IDLE` / `JUST SWAPPED` / `ACTIVE RUNNING`.
- **Shared frame** `presentation/arena/ui_panel.gd` (`draw_panel`, `banner`, `slot`, `key_badge`, themes menu/info/victory/defeat) used by the menu, its description box, the HUD skill tooltip (key badge, name, Edge cost, icon; no CD line) and the DEFEAT/VICTORY panels (Cinzel banner title, all lines kept).
- **HUD:** removed the weapon info box (`RMB / FORM OFF / CD READY`), `Q SWAP` and its lockout bar, every `CD` text, `Hud.swap_status`/`next_weapon`/`weapon_active_line`, and the `weapon_swapped` puff/sound. Cooldowns show only on the icons (rings, seconds on the dagger/scythe slot). The boss panel hides while the menu is open. `input_bindings.gd`: `arena_weapon_swap` erased; new `menu_toggle`, `menu_tab_prev/next`, `menu_left/right`. Title Controls page: `TAB:CHARACTER MENU`, `RIGHT CLICK:WEAPON ACTIVE` (R and F1 share a line to keep the page height).
- Tests: new `tests/smoke_character_menu.gd`; migrated `smoke_dual_dagger_presentation`, `smoke_chain_scythe_presentation`, `smoke_weapon_buff_presentation`, `smoke_animation` (equip requests, no box/hint checks), `smoke_title` (TAB). Docs: `docs/architecture.md` ("Weapon equip and the character menu", input table, older swap notes marked superseded).

Verified: `python harness/checks/run_tests.py --worktree .` all suites green (core: 217 tests, 0 failed). Windowed captures (`godot --path . --script res://tests/smoke_character_menu.gd -- --capture`, 14 PNGs, deleted after review) of STATS (plain, weapon hover, aspect hover, stat hover, with the dagger and with the scythe), INVENTORY with selection, EQUIPPED and NOT NOW feedback, the HUD without the old box, the skill tooltip, DEFEAT and VICTORY were compared with the mockups: layout matches; fixed from them: the scythe figure spilled out of its box (now clipped) and the boss panel showed through the veil above the menu (now hidden while open). **Known/for the human:** the world is frozen while the menu is open, so the swap lockout does not run down there: a second equip in the same visit is refused (`JUST SWAPPED`) until the menu is closed for a third of a second; each equip request advances the world by one tick. **Not judged:** feel of the controls in motion, readability at 1x/on a real screen, whether `NOT NOW` reasons read clearly, the defeat palette.

## Chain Scythe and Reaper's Coil in the game: presentation wiring (2026-10-21, NOT merged, NOT committed)

Done by Claude Code while Codex is out (temporary override: Claude may edit `presentation/` and `art/`); no `core/` change. Branch `agent/art/gemini-import`, uncommitted. The scythe now plays with its own art: `totoy_scythe_*` frames (prefix swap like the dagger), swings 1-3 with the `fx_scythe_arc_*` arcs on the active and early recovery ticks (mirrored with the hero), no katana slash, aura or darkening; Reaper's Coil poses by `reaper_coil_phase`/`phase_tick` (windup, whip, pull, 8 spin frames, recover); a runtime chain from the frame's `chain_origin` (manifest) to the hook/target point with the tumbling scythe head, hook clink with shake and flash, drag streaks, dust and scuff decals, the boss dragged in its `golem2_staggered_*` frames, a stagger burst on the chest and dizzy stars for the stun, the spin ring halves behind/in front of Totoy with hit sparks and flash, a landing poof and the pull on a miss; event effects capped at 40. New cut-in `presentation/arena/reapers_coil_cutin.gd` ("REAPER'S COIL" / "HOOK - DRAG - STAGGER", banner yanked out to the left, about 1.25 s, freezes the world; each weapon's cut-in plays only for its own active). HUD: scythe medallion, `SCYTHE` label, Reaper's Coil slot with run/cooldown ring, `RMB 50E / COIL` (`REAPER'S COIL` does not fit the box) / `COILING` / `CD`, the swap cycle reported. A right click also sends the mouse aim (the coil throws toward the mouse). Audio reuses `swing`, `deflect`, `dash`, `posture_break`. Details: `docs/architecture.md` ("Chain Scythe", Presentation).
- New: `presentation/arena/scythe_effects.gd`, `presentation/arena/reapers_coil_cutin.gd`, `tests/smoke_chain_scythe_presentation.gd`. Changed: `animation.gd`, `arena.gd`, `hud.gd`, `input_bindings.gd`, `weapon_buff_view.gd`, `tests/smoke_animation.gd`, `tests/smoke_weapon_buff_presentation.gd`, `tests/smoke_dual_dagger_presentation.gd` (the dagger swap now goes to the scythe, then the katana).

Verified: `python harness/checks/run_tests.py --worktree .` all suites green. Windowed captures (`godot --path . --script res://tests/smoke_chain_scythe_presentation.gd -- --capture`, 38 PNGs, deleted after review) of idle with the HUD, walk left/right, swings 1-3 at all four arc phases and a left swing, the coil wind-up, the hook in flight, the hook bite, the drag, the stagger burst, four spin moments with stars, recovery, the cooldown HUD, the miss poof and pull, and nine cut-in moments were looked at; fixed from them: drag dust and scuffs missing on short drags (now paced from the drag start). **Not judged:** feel and readability in motion (stills only), the sound choices, whether the tilted stagger frame plus streaks read as "dragged" to the human, the chain's thinness at 1x, balance. Known: during normal swings the boss's white hit flash covers the hero standing behind it (existing draw order); the landing poof covers the scythe head for its first frames.

## Chain Scythe sprites imported (2026-10-20, NOT merged, NOT committed, NOT wired)

The human approved the Chain Scythe review art (v1.1). Claude Code (temporary override while Codex is out), branch `agent/art/gemini-import`, art only: no `core/`, `tests/`, `presentation/*.gd` or `docs/architecture.md` change. `python tools/art/import_chain_scythe_sprites.py` (deterministic, two runs identical) writes 137 sources: `totoy_scythe_*` (the hero2 numbering exactly, 48 frames: idle 4, walk 6, dash 4, parry 6, hurt 4, victory 6, attack1-3 x 6) plus Reaper's Coil poses `totoy_scythe_coil_{windup 2, whip 3, pull 3, spin 8, recover 2}`, effects `fx_scythe_arc_*`, `fx_scythe_spin_{back,front}_*` (rx 36), `fx_scythe_flying_*`, `fx_chain_{whip,link,hook,pull,dust,scuff,stagger,stars,land}_*`, and `ui_weapon_chain_scythe_1` / `ui_aspect_reapers_coil_1`. Manifest: `art/build/chain_scythe_sprites_manifest.json` (anchors, body sources, hands, `chain_origin`). Sprite table: `art/reference/chain_scythe/README.md` "In-game sprites". Feet rows match hero2 for all 66 hero frames. Validate (840 sources), build, preview, 57 Python tests, Godot import and the presentation smokes pass. Exception: `smoke_dual_dagger_presentation` fails "swap back to the katana set", because the concurrent core work now cycles through three weapons. **The atlas is 256x8126**, close to the 8192 limit, so the next set needs a second atlas or a wider one. Wiring: done 2026-10-21 (entry above).

## Chain Scythe and Reaper's Coil in core (2026-10-20, NOT merged, NOT committed)

Core only (Claude Code), branch `agent/art/gemini-import`, uncommitted; no `art/`, `tools/` or `presentation/` change (another agent was importing the scythe art at the same time). Human-approved design: a third weapon `chain_scythe`. **Swap** Q now cycles katana -> dagger -> scythe -> katana (all swap rules, the lockout and per-weapon cooldowns unchanged; `Weapons.IDS`). **Combo:** 3 wide sweeps, 22/21/34 ticks (katana 19/18/29), reach x1.3/1.3/1.4 of `ATTACK_RANGE` (34 px), arc `SCYTHE_ARC_DOT` -0.2 (about 102 degrees each side, it hits straight to the sides; katana 0.2), damage x1.0/1.1/1.7, posture 5/5/9 per hit (others keep 4), +25 Edge. New per-weapon accessors `Weapons.arc_dot`, `Weapons.swing_posture`; `_land_player_hit` takes the posture. **Reaper's Coil** (right click, 50 Edge, 1200-tick cooldown from activation, needs a living boss, any distance, free action like the barrage; player state `reaper_coil`, invulnerable and immobile): HOOK (chain 12.5 px/tick up to 150 px in the aim direction, stopped by props and the wall) -> on the boss: the boss's attack is cancelled (`Boss.interrupt_for_drag()`, telegraphs dropped), DRAG (10 px/tick until 8 px edge to edge, prop sweep, arena kept), then the boss is `staggered` for exactly 45 ticks from the drag's end (new boss state; no attacks or walking; a broken boss stays broken), SPIN (2 hits at spin ticks 4 and 12, radius 36, 1.2 x `ATTACK_DAMAGE`, posture 10, +5 Edge, normal hit rules), recovery 10; on a miss: PULL the player 8 px/tick to where the chain stopped, recovery 8. Ends `complete`/`missed`/`boss_dead`/`death`. The form (`weapon_form` `reaper_coil`, HUD duration 58) lasts exactly the skill. New events `reaper_coil_started/hooked/missed/drag/spin/ended`, `reaper_coil_hit` on spin `attack_hit`s; snapshot player `reaper_coil_phase/_phase_tick/_from/_target/_spin_hit`, boss `dragged`, `stagger_ticks_left`. Save profile accepts `chain_scythe`. Interface and the presentation to-do list: `docs/architecture.md` ("Chain Scythe / Reaper's Coil").
- **Core side effects:** `GameCore.arena_point` (the per-tick arena clamp) now finds a nearby free spot when a prop stands too close to the wall for push-out (a body used to stay 1 px inside the altar at the south wall), and `_free_spot` (player pushed out of the boss) keeps the player out of props (a player squeezed between the boss, the west wall and a tree used to land inside the tree for a tick). Found by the new soak/spot tests; only cases that used to overlap change.
- Files: `core/tuning.gd`, `weapons.gd`, `player.gd`, `boss.gd`, `game_core.gd`, `game_event.gd`, `snapshots.gd`, `input_frame.gd` (comments), `save_profile.gd`; new `tests/core/test_chain_scythe.gd` (25 tests); `tests/core/test_dual_dagger.gd`: 4 tests that assumed the 2-weapon toggle now step through the scythe (marked in comments); katana and dagger numbers unchanged.

Verified: core tests 210, all pass. Eleven mutations each caught by the new tests, then restored byte-identical (arc as narrow as the katana, telegraphs kept on hook, stun one tick short, chain ignoring props, drag onto the player, no invulnerability, 2-weapon toggle, boss left held after the player's death, one spin hit, no pull on a miss, no squeeze search in `arena_point`). `python harness/checks/run_tests.py --worktree .`: everything green **except `smoke_dual_dagger_presentation.gd`** ("swap back to the katana set", line 177: a swap from the dagger now goes to the scythe; the test needs a second swap after the lockout; not edited here because it is outside the core/tests-core scope of this task). **Presentation not done:** the scythe currently uses the katana frame set, the coil would play the Black Form cut-in and darkening, the boss has no `staggered` frames, no chain/spin effects, no HUD label (see the to-do list in `docs/architecture.md`). **Not judged:** feel and balance of every number (first guesses; e.g. the coil deals 6 armored damage of 380 but sets up a 45-tick stun), whether 8 px/tick pull and 10 px/tick drag read well.

## Leaning hero imported: katana, dagger and Lightning sets lean (2026-10-20, NOT merged, NOT committed)

The human approved the leaning hero sheet (`art/reference/hero_lean/`) and asked to import it and make the dagger set lean too: upright only for idle and victory; walk, dash, attack1-3 (dagger also attack4), parry and hurt lean. Claude Code (temporary override while Codex is out), branch `agent/art/gemini-import`, uncommitted; no `core/` or `tests/core/` change, no presentation code change (names, frame counts and anchor convention kept, so `animation.gd` is untouched).
- **Pipeline (durable):** the upright `hero2_*` frames now live in `art/reference/hero_lean/upright/` (byte-identical to the committed ones; the backup). `tools/art/import_gemini.py` writes hero2 sheets there and then runs the lean step automatically; `python tools/art/make_hero_lean_sheet.py --install` writes `art/src/hero2_*` (header "generated ... do not hand-edit"). A test re-import of Hero_Walk/Hero_Attact1 reproduced the upright files byte for byte and the same in-game frames. AGENTS.md section 5 got one sentence about it.
- **Lean step changes:** walk 3/6 (passing frames) use stride 1.1 instead of 1.3 (blocky thighs); a clean-up pass re-inks body colours exposed on the silhouette edge (the importer's outline rule) and drops lone ink spurs (outline breaks). `DAGGER_POSES` adds the swing-4 bodies (lean 8, 6, 18, 21, 16, 10). `Frame.map_point`/`turn_at` expose the warp.
- **Dagger + Lightning:** `tools/art/import_dagger_sprites.py` builds every body with the lean module (from the upright frames) and carries the `HANDS` points through the same warp (`lean_hands`; `LEAN_HANDS` overrides, empty: all 54 dagger frames were checked on 9x grids, daggers sit in the fists). Katana-outline crumbs of at most 6 px are dropped. Regenerated: 54 `totoy_dagger_*`, 48 `totoy_lightning_*`, `fx_lightning_afterimage_1-6` (built from dash 3 / attack1 4), manifest and `docs/previews/dual_dagger_import_*`. Idle/victory dagger and lightning frames are byte-identical to before.
- **Checks:** feet rows identical old vs new for every frame of the three sets (only blade/dagger tips reach the ground row in the slam frames: katana attack3 3-5 tip on the anchor row, dagger attack4 4 tip 2 px below as before +1). Black Form darkening (runtime recolour of `hero2_*`), HUD portrait, shadow (drawn at the actor position) and head anchors (boss only) need no change. `barrage_frame` uses the regenerated lightning attack1-4 frames.
- **Review files:** `docs/previews/hero_lean_ingame_{katana,dagger,lightning}.png` (+ `_katana_grass`, `_dagger_grass`), OLD vs NEW at 4x; `docs/previews/hero_lean_ingame_{katana,dagger}_combo.gif` (walk, full combo, dash at 4x, half speed); `art/reference/hero_lean/` review files regenerated; README rewritten.

Verified: `validate_art.py` (703 sources OK), `build_art.py`, `preview_art.py`, `python -m unittest discover -s tests` (57 OK), Godot import exit 0, `python harness/checks/run_tests.py --worktree .` all suites green. Windowed in-arena captures (walk, dash, full combo; katana and dagger, saved outside the repo) looked right: lean visible, feet on the shadow, no frame jumps, daggers in hand, the dagger finisher and sky bolt intact. **Not judged:** whether it feels right in motion at full speed and whether the remaining 1-px roughness at 4x is acceptable (the human's call); the Black Form look was only checked by the smoke test, not by eye. Note: `import_reference.py --replace` deletes every `art/src/totoy_*.txt`, which now includes the dagger and Lightning sets; re-run `import_dagger_sprites.py` after it.

## Black Form cut-in redone in the shared cut-in format (2026-10-19, NOT merged, NOT committed)

The human approved the Lightning Form cut-in ("this will be our cutout art format") and asked for the Black Katana cut-in in exactly that format. Claude Code (temporary override while Codex is out), branch `agent/art/gemini-import`, uncommitted; no `core/` or `arena.gd` change (the cut-in keeps its API: `start`/`stop`/`advance`/`active`/`available`/`clock`/`preview_time`/`DURATION`/`finished`).
- **Art** (`python tools/art/export_black_form_cutin.py`, Pillow only, fixed seeds, two runs give identical files; it imports the mask/easing/banner helpers from `export_lightning_cutin.py`, so both cut-ins are built the same way): the three black-katana concept poses (crouch, ready, rising slash from `art/reference/black_katana_form/concept_v1.png`) with the painted smoke stripped (wide near-black areas; his thin outlines stay), area-averaged to pixel art (50/64/72 px tall), snapped to Totoy 36 (no gold/red, hard alpha), enclosed gaps filled with ink, then x6 nearest: violet rim light on the top/left edge, 1px ink gap, lilac rim with a pale catch-light, indigo and ink falloff, thin ink smoke tendrils with lilac edges and cream motes; `_sil` impact frames (ink, cream line, lilac outline, more tendrils); `black_form_aura.png` (12 dark-flame frames, 6x2 atlas x8, same size as the lightning aura); `black_form_slash_1..4` (lead line, the strike: a black katana crescent shaded out to a cream cutting edge with two echo cuts, afterglow, drifting fragments); `black_form_flash_1..3` (an ink pop with one cream cut, dense speed lines, thinning lines); `black_form_cutin.json` (same keys as `lightning_cutin.json`, `slashes` instead of `bolts`). Preview `black_form_cutin_preview.gif` and `black_form_cutin_contact.png` are untracked review aids. The old black_form files had the same names and were replaced; nothing was left obsolete.
- **Player** `presentation/arena/black_form_cutin.gd`: rewritten to follow `lightning_form_cutin.gd` step for step (same timeline: flash pop, banner slam 0.03-0.17, crouch 0.10, cuts 0.37/0.60 with ink-silhouette impact frame then a veil, the crescent breaking out over the screen on the burst, "BLACK FORM" slam at 0.66 in the pixel font with the buff's real numbers as subtitle, exit 0.88-1.04; SPEED 0.85, so the world freezes about 1.25 s instead of 1.78 s). Differences: dark violet banner with a lilac/cream border, lilac speed and radial lines, the banner dashes out to the left. Nearest filtering, textures and glyphs warmed up at load. Two parallel scripts on purpose: sharing drawing code would mean editing the lightning script.
- **Tests:** `smoke_black_form_cutin.gd` checks the new files, the json lists, palette/hard alpha on five assets, the new timeline (flash, slash, beats, banner), the subtitle numbers, plus the old freeze/resume/restart checks; `capture_cutin.gd` captures at the lightning capture's moments.

Verified: `python harness/checks/run_tests.py --worktree .` all green (including `smoke_dual_dagger_presentation.gd`, lightning unchanged). Looked at: the contact sheet at 320x180, preview frames at 800x450 and nine windowed in-game captures (deleted after review); fixed from them: smoke holes giving a maze of rims, fat smoke blobs, bubble-like smoke puffs, wrap-around artefacts and a too-thin strike. **Not judged:** whether it feels right in motion (stills only), whether the human likes the pose pixels at x6 (the lightning poses are x12: the painted concept needs more pixels to keep a face, so a Black Form art pixel is half the size of a Lightning one), and the dark aura is subtle on the violet banner by design.

## Lightning Barrage: the dagger right click is now only 8 automatic slashes (2026-10-19/20, NOT merged, NOT committed)

Human: "make the right click skill of the dagger automatic: slash on every direction, at least 8 slashes". Claude Code, core and presentation (temporary override while Codex is out), branch `agent/art/gemini-import`, uncommitted. Activating Lightning Form (needs the boss alive, any distance) runs an automatic **Lightning Barrage** after the cut-in: new player state `lightning_barrage` (no movement or actions, facing the boss, invulnerable), 8 blink-slashes 6 ticks apart, one from each side in `LIGHTNING_BLINK_ORDER` (blocked side: nearest free side not yet used), each a real hit 2 ticks after its blink (normal armor/posture/counter rules, 0.6 x `ATTACK_DAMAGE`, +5 Edge), the 8th also calls the sky lightning strike; it ends 10 ticks after the last hit (55 ticks, about 0.9 s), on boss death or on player death. **Second instruction from the human: the 6 s Lightning Form is removed; the right click is ONLY the barrage.** Removed: the 360-tick form duration (`LIGHTNING_FORM_DURATION_TICKS`), x2 attack speed, x1.25 walking speed and the x1.0 damage constant (`LIGHTNING_FORM_ATTACK_SPEED_MULT`, `_MOVE_SPEED_MULT`, `_DAMAGE_MULT`), blinking manual swings (`LIGHTNING_BLINK_RANGE`, `Player.blink_requested`/`blink_count`/`_facing_locked`, `GameCore._resolve_lightning_blink`), and the flickering lightning dash afterimages in `arena.gd`. The form (`weapon_form` `lightning_form`, buff state, aura, lightning frame set, HUD run ring) now lasts exactly the barrage (`Weapons.active_duration(dual_dagger)` = 55 ticks) and `weapon_buff_ended` fires on the barrage's last tick; then the HUD slot shows the cooldown ring. Kept: 60 Edge, the cut-in, the 25 s cooldown from the activation, the 8th-slash sky bolt, invulnerability, per-weapon cooldowns; swap is refused during the barrage and allowed on the next tick. With the boss dead the press is refused (no Edge spent). HUD line reads `BARRAGE` while it runs; the cut-in subtitle now says `8 BLINK STRIKES / SKY BOLT`. New events `lightning_barrage_started` / `lightning_barrage_ended`, `barrage_slash` on the barrage's `lightning_blink` / `attack_hit` / `lightning_strike`, `source` on `lightning_strike`, snapshot `lightning_barrage_slash(_tick)`. Numbers in `core/tuning.gd` (`LIGHTNING_BARRAGE_*`), first guesses. Interface: `docs/architecture.md` ("Lightning Barrage").
- Core: `tuning.gd` (form duration/speed/walk/damage constants and blink range removed), `game_event.gd`, `weapons.gd` (`has_lightning_barrage`, `barrage_slashes`, `barrage_total_ticks`), `player.gd` (state, `start_barrage`/`end_barrage` (which also ends the form), `barrage_target_alive`, `die()` split out of `take_damage`; manual blink removed), `game_core.gd` (`_resolve_lightning_barrage`, manual blink removed, shared `_land_player_hit`, `_lightning_strike` takes the mult and event extras), `snapshots.gd`.
- Presentation: `hud.gd` (`BARRAGE` line), `lightning_form_cutin.gd` (subtitle), `animation.gd` (`barrage_frame`: Lightning dagger attack frames, swing (k-1)%4+1, strike frame on the hit tick), `arena.gd` (barrage blinks put the cut on the hit tick and skip the mid-path afterimage, which would sit on the boss; barrage hits flash the boss 3 ticks instead of 6; the 8th hit is a finisher; a small burst on `lightning_barrage_ended`; lightning dash afterimages removed), `lightning_effects.gd` (`BARRAGE_HIT_FLASH_TICKS`).
- Tests: new `tests/core/test_lightning_barrage.gd` (17 tests); `test_dual_dagger.gd` rewritten for the form (form = barrage and ends with it, nothing lingers after it, needs Edge and a living boss, cooldown from activation, no refresh, death; swap refused for the whole barrage then allowed; the manual-blink tests are gone, the spot tests live in the barrage file); `smoke_weapon_buff_presentation.gd` (dagger HUD: run ring and `BARRAGE`, then the cooldown ring); `smoke_animation.gd` (every barrage slash/age names an existing lightning attack frame; the real form timeline reaches the state; swings after it use the plain dagger frames); `smoke_dual_dagger_presentation.gd` `lightning_form()` (look and aura only during the barrage, plain dagger after, no blinks, no lightning afterimages, cooldown ring) and `barrage()` (8 blinks from 8 sides with all effects, strike pose on the hit tick, boss not white between slashes, finisher bolt, effect/particle count bounded, everything expires, no missing frames, arena loop: cut-in freezes, barrage then runs, restart cancels it).

Verified: `python harness/checks/run_tests.py --worktree .` all green (185 core tests after the form removal). Seven barrage mutations and four form-removal mutations (form outliving the barrage, activation on a dead boss, x2 speed kept, the buff timer ending the form on its own) each caught, then restored. Windowed captures (deleted after review) of slashes 1/2/5 at blink, hit and gap, and the finisher at 0/2 ticks were looked at; fixed from them: the boss stayed a white silhouette for the whole barrage and the mid-path afterimage sat on the boss. **Not judged:** feel and readability in motion (stills only; the barrage is dense: cut, sparks and aura cover much of the boss during the second), balance (8 armored slashes + bolt = 21 HP of 380), sound (reuses the dash cue per blink).

## Dual Dagger and Lightning Form in the game: presentation wiring (2026-10-19, NOT merged, NOT committed)

Done by Claude Code while Codex is out (temporary override: Claude may edit `presentation/` and `art/`); no `core/` change. Branch `agent/art/gemini-import`, uncommitted. The approved dagger and lightning art is now used in play:
- **Input:** Q (gamepad right shoulder) swaps weapons (`arena_weapon_swap` -> `weapon_swap_pressed`).
- **Hero frames by weapon** (`animation.gd`): katana `hero2_*`, dagger `totoy_dagger_*` (4-swing combo), Lightning Form `totoy_lightning_*`; swing lengths from `Weapons.swing_phases` (no more out-of-range on swing 4). In the form the dagger's active phase is one tick, so a one-tick phase shows its key (strike) frame.
- **Lightning Form look:** lightning aura back/front layers (no Black Form darkening, black aura or katana slash on the dagger), flickering lightning afterimages on dashes.
- **Blink** (`lightning_blink`): departure burst + afterimages, a chain bolt from the old to the new spot, arrival burst, small shake and pale flash, then a lightning cut through the boss from the blink side when the swing's windup ends; lightning sparks on hits.
- **Sky strike** (`lightning_strike`): the tall bolt onto the boss (2x when the boss is low on the screen), white flash, strong shake, scorch decal, sparks; the boss flash and hurt pose come from its normal `damage_taken`.
- **Cut-in** (`presentation/arena/lightning_form_cutin.gd`): flash pop, banner slam, crouch with aura, ready-silhouette cut, burst with bolts, "LIGHTNING FORM" title slam (same pixel font as Black Form) with a subtitle, banner dashes out to the right. About 1.25 s (the preview's 1.04 s at 0.85 speed); freezes the world like Black Form; Black Form still plays only for the katana. Nearest-filtered (the art is integer-scaled palette pixel art), textures and glyphs warmed up at load.
- **HUD:** the dagger medallion, a Lightning Form slot with its icon and run/cooldown ring, `RMB 60E / LIGHTNING or FORM nS / CD`, and a `Q SWAP` hint that dims while a form runs, the hero is busy or the lockout runs (with a small lockout bar).
- New files: `presentation/arena/lightning_effects.gd`, `presentation/arena/lightning_form_cutin.gd`, `tests/smoke_dual_dagger_presentation.gd`; changed `animation.gd`, `arena.gd` (the F1 aim-debug draw is kept), `hud.gd`, `input_bindings.gd`, `weapon_buff_view.gd`, `tests/smoke_animation.gd` (all three frame sets, every state, swings 1-4, real dagger and form timelines), `tests/smoke_weapon_buff_presentation.gd` (dagger form HUD/aura).

Verified: `python harness/checks/run_tests.py --worktree .` all green. Windowed captures (`godot --path . --script res://tests/smoke_dual_dagger_presentation.gd -- --capture`, deleted after review) of dagger idle and walk-left, swings 1-4, form with aura and walking left, two blinks over three ticks, the dash in the form, the sky strike at 0/2/5/9 ticks and nine cut-in moments were looked at; the cut-in aura spilling outside the banner was fixed (clipped like the preview). **Not judged:** whether it feels fast and readable in motion (stills only), the sound choices (reused cues: dash for blink, posture break for the strike), balance. Known look issues: on a blink to the side the hero can stand on the edge of the boss's big shadow, and when both stand at the same height the boss shadow can cover the hero's feet (existing draw order); the strike's first tick is mostly the white flash; the boss panel can overlap the bolt's top.

## Dual Dagger, weapon swap and Lightning Form in core (2026-10-19, NOT merged, NOT committed)

Core only (Claude Code), on `agent/art/gemini-import`, uncommitted. Second weapon `dual_dagger`: swap with the new input intent `weapon_swap_pressed` (Q later; idle/walk only, not during a buff/form, 20-tick lockout, resets the combo, `weapon_swapped` event; the player still starts with the katana), a fast short-reach 4-hit combo (12/12/12/21 ticks, reach x0.75, damage 60%/60%/60%/90% of a katana hit 1, +20 Edge per hit), a lightning strike when swing 4 connects (`lightning_strike` event, 20 base damage under the normal armor/counter rules, +8 posture), and the right-click Lightning Form (60 Edge, 360 ticks, 1500-tick cooldown, attack speed x2, walk x1.25, damage x1.0; every swing within 150 px of the boss first blinks next to it, cycling 8 sides in the order 0,3,6,1,4,7,2,5, with 6 i-frame ticks; `lightning_blink` event). Per-weapon numbers are picked by the new `core/weapons.gd`; the katana buff now uses the same plumbing and each weapon keeps its own active cooldown (`player.active_cooldowns`; `buff_cooldown` is the equipped one). New snapshot fields: player `combo_max`, `weapon_form`, `move_speed_mult`, `lightning_blink_*`; HUD `weapon_cooldowns`, `weapon_swap_lockout_*`. Save profile accepts `dual_dagger`. Interface documented in `docs/architecture.md` ("Dual Dagger"). Tests: `tests/core/test_dual_dagger.gd` (28 tests); `python harness/checks/run_tests.py --worktree .` all green; existing tests unchanged. Six mutations checked (each caught by a new test, then restored). **Presentation to do:** bind Q; read swing lengths via `Weapons.swing_phases` (`animation.gd` indexes `Tuning.SWING_*`, which has 3 entries and would go out of range on dagger swing 4); draw the bolt from the sky on `lightning_strike` and the blink flash on `lightning_blink`; HUD per weapon. Not judged: feel and balance of every number (first guesses; the human playtests).

## Big ruins arena: a tiled stone plaza (2026-10-19, NOT merged, NOT committed)

Branch `agent/art/gemini-import`, changes left in the working tree. The arena is now **800x480** (`Tuning.ARENA_SIZE`, 50x30 tiles) on the same 320x180 screen: `arena.gd` has a `Camera2D` that follows the player (leaning a little towards the boss), snapped to whole pixels and clamped to the arena; the HUD stays in screen space (the boss panel converts the head with `world - view_origin`). Solid props are circles in `core/arena_layout.gd` (`core/obstacle.gd`), resolved by the core for both bodies (no tunnelling, also dashes, Gale Cut and the charge) and listed in `snapshot.obstacles`; see `docs/architecture.md` "The arena".

The human rejected the first look (a procedurally drawn flagstone floor and about 100 random props). Redone:
- **Floor from our tiles on the grid.** `tools/art/make_arena_ground.py` now lays `presentation/arena/arena_ground.png` cell by cell from `art/src` tiles only (mirrored at most, never altered): grass outside; one big plaza of `stone_*` tiles with cut corners, a `mossstone_*` rim, eight moss patches, four worn `cracked_*` spots and grass taking back three corners.
- **New tiles for the ring and the medallion** (`tools/art/make_plaza_tiles.py`, palette only, no gold/red): `plaza_ring_<c>_<r>` (35 overlay tiles, one quarter of an elliptical double ring of light stone blocks with 16 marker stones between the rings; the ground tool mirrors it four ways) and `plaza_emblem_1..16` (a 64x64 round medallion with a teal shield and a sword, 4x4 tiles). They have transparent pixels and are drawn over the floor.
- **Two new prop sprites** (`tools/art/make_plaza_props.py`): `prop_statue_1` (32x48 mossy guardian on a plinth) and `prop_chest_1` (16x16).
- **Few, deliberate props.** Solid (22 colliders, 18 sprites): pillars at the four plaza corners and four along the long edges, the statue at the north end with a chest either side, the altar at the south end, two fallen columns at the west and east edges, a tree in each grass corner. Nothing solid inside the ring. Cosmetic (`arena_decor.gd`, 23 hand-placed pieces, no random scatter): a broken wall along the north edge, flower and grass clusters in the corners, four fallen stones on the cracked spots, two bushes. All props now draw at integer scales (1x, trees and altar 2x).
- Tests: `smoke_arena.gd` expects the 800x480 ground and checks the camera stays inside the arena; `smoke_profile.gd` fights in the middle of the plaza and compares the boss panel with the head in screen space. `tests/capture_arena_view.gd` (windowed) saves seven camera views to `art/build/arena_view_*.png` (deleted after review, regenerate when needed).

Verified: validate/build/preview pass (514 sources), `python harness/checks/run_tests.py --worktree .` passes (Python tests, import, core tests, every smoke suite). **Not judged:** whether it looks good (screenshots only: it reads as a clean, structured plaza; the stone tiles show faint horizontal lines at the tile rows, the moss patches are subtle because `mossstone_*` is close to `stone_*`, the plaza edge meets the grass with a hard tile edge, and the statue and chest are simple procedural sprites an artist could improve). Nobody has played the bigger arena, so fight spacing and camera feel are unjudged. The floor is still drawn at 0.72 brightness by `arena.gd` (unchanged), which darkens the palette colours on screen.

## Menu: clear background, pixel lettering (2026-10-19, NOT merged)

Human: they want a CLEAR (not pixelated) background and the TEXT pixelated while staying readable. This replaces the earlier whole-screen pixel filter (removed with its shader). The painting and the plaque logo are drawn smooth again. The menu lettering (items, controls and credits pages) is drawn by `title_text.gd` into a transparent 320x180 SubViewport (`title.gd` `_add_text_layer`, `draw_text_layer`) and shown through `pixel_text.gdshader`: every pixel is cut to fully opaque or fully transparent and snapped to the nearest of the 32 unreserved Totoy colours, so the text is hard-edged game-resolution pixels over the smooth picture. For readability: Cinzel at weight 900, items 13 px, page text 10 px (rows 10 px apart; the credits were shortened to 13 lines), the action column moved to x=104, items in a brighter colour, and the chosen item gets an opaque navy plate with a cream line (translucent fills would be cut away by the shader). The record line stays removed (stats are still saved). `smoke_title.gd` checks the lettering layer and shader, that the painting and logo keep linear filtering, that every line fits and that both pages end above the back line. Judged from screenshots only. Follow-up: the human asked for the logo to match the pixel lettering, so the menu now shows `title_logo_pixel.png` (the same plaque at game resolution: 190 px wide, premultiplied area average, hard alpha, snapped to the 32 unreserved Totoy colours, nearest filtering), made by `tools/art/make_title_logo.py` from the smooth 1800 px drawing, which is kept as the fallback; `smoke_title.gd` checks the pixel logo's size, palette and hard alpha.

## Title logo and menu font (2026-10-19, NOT merged)

The human supplied a reference logo (385x215 px: a carved plaque with gold capitals, a small violet-winged "OF", teal gems and vines) and asked for the menu title to look like it, with that font for the menu text, adjusted to our vibe. With their approval **Cinzel** (OFL 1.1, Google Fonts, 125,468 bytes; licence and hashes in `presentation/fonts/`) was downloaded as the closest free match to the carved capitals, and the logo was **redrawn sharp** (the reference is too small to enlarge): `tools/art/make_title_logo.py` draws a 1800x920 plaque (dusk grey-violet stone with cracks and moss, a bevelled frame, gold-edged Cinzel letters "ADVENTURE / OF / TOTOY", teal and violet gems, violet wings, vines, rim glow and shadow) to `presentation/menu/title_logo.png`. It follows the reference's layout, not its pixels; the colours are cooler than the reference's warm wood. `title.gd` shows it as a smooth centred sprite (190 game px wide) on the menu screen only; the menu items, the record line, the controls and credits pages now use Cinzel (`Hud.menu_font()`), with a violet selection plate; the in-game HUD keeps the pixel font. Pages were re-laid out for the new font (sizes 8 to 20, rows 9 px apart) and `smoke_title.gd` now checks the logo sprite, the font and licence, credit names, that every line fits its column and that both pages end above the back line. If the logo file is missing the title falls back to plain Cinzel lettering. Judged from screenshots only; the plaque is a procedural drawing, so an illustrator could do better.

## Menu without characters (2026-10-19, NOT merged)

The human asked to remove the hero and the golem from the menu. `title.gd` no longer draws any character, shadow or sprite atlas (the idle animation code is gone); the pixel-art fallback background no longer has shadows baked in (`make_menu_background.py` regenerated). `smoke_title.gd` dropped the idle-frame and shadow checks and asserts no characters are drawn.

## Painted menu background (2026-10-19, NOT merged)

The human supplied a painting (ruined arches, a giant glowing tree, waterfalls; `art/reference/menu_background_source.jpg`, 2000x1116) and asked for it as the menu background, with lighting and colour edited to fit the game. `tools/art/grade_menu_background.py` crops it to 16:9 and grades it to the game's dusk mood: cooler and darker, shadows toward violet, the bright sky and sun rays turned into pale moonlight, a twilight gradient on the sky, a vignette, and a calmer blurred darker area behind the menu (output `presentation/menu/menu_background.jpg`, 1920x1080). `title.gd` shows it with a smooth-filtered sprite behind everything (it is a painting, not pixel art), draws soft shadows under the live idle hero and golem, keeps the fireflies, and dims it on the controls and credits pages. The earlier pixel-art arena background (`menu_background.png`, composed from the game's own tiles) stays as the fallback if the painting is missing. `smoke_title.gd` checks the painting's size and sprite, keeps the palette and baked-shadow checks on the fallback, and the original is kept. **Provenance to confirm:** I do not know where the painting comes from or its licence (it looks AI-generated or stock); the credits say "menu painting: supplied by the owner". Please confirm the source and licence before any public release, and change the credits line to the real attribution. Style note: the painting is smooth illustration next to pixel-art sprites; that is the human's call.

## Cut-in lag fixed, menu background (2026-10-19, NOT merged)

Human feedback: the Black Form cut-in is good but lags a little. Measured: the title slam rasterised new glyph outlines at big sizes every frame (260-570 ms per frame) and the halftone dots cost about 10 ms per frame. Fixed: one invisible warm-up pass at load builds the textures and glyph caches, the title uses six fixed sizes with fewer outline passes, and the dots are one texture mapped onto the banner. Draw cost went from 11.7 ms average / 266 ms worst to 0.4 ms / 0.7 ms (one 43 ms hitch remains at the moment of activation, outside the cut-in drawing; likely the first-play audio, not investigated).

Menu background (the human asked for one that fits the game): no image generator is available in this session, so `tools/art/make_menu_background.py` composes it from the game's own art: grass, flagstone, cracked and mossy tiles in a ragged-edged arena ring, ruins, trees, rocks and walls from the props, a dusk grade, a moonlight pool, a vignette, a calm band behind the menu, and shadows baked under the live characters, then snapped to the Totoy 36 palette (checked: no other colours, no reserved gold/red). Output `presentation/menu/menu_background.png` (320x180, deterministic seed). `title.gd` draws it with the animated idle hero and golem on their shadows, drifting pixel-row mist and 14 pulsing fireflies; the controls and credits pages dim it. `smoke_title.gd` checks size, palette, baked shadows and the idle frames. It is not hand-painted art: if you want illustrated key art, an artist or an image generator is needed.

## Black Form cut-in in the game (2026-10-19, NOT merged)

The human approved the preview (`docs/previews/black_form_cutin_v3.gif`, kept untracked: 4 MB) and asked for it in the game. Right-clicking the Black Katana buff now plays a 1.8 s cut-in on the HUD layer, in the style of a Mobile Legends collab ult cut-in: a slanted banner slams in from the left with three pose beats (crouch, rise, burst) using the artist's real black-form concept poses, impact-silhouette flashes, speed lines, light sweeps, aura flames, the title "BLACK FORM" and a subtitle with the buff's real numbers (+50% attack speed, +40% damage, read from `Tuning`), then leaves. **The arena does not step the core while it plays** (`arena.gd` `_physics_process` returns early), so no game time passes, the buff timer does not run and no input is lost; the existing hand-over ring and aura start when play resumes. Files: `presentation/arena/black_form_cutin.gd`, art in `presentation/cutin/` made by `tools/art/export_black_form_cutin.py` (isolated poses with a violet rim, impact silhouettes, a 12-frame aura atlas, json; painted art from `art/reference/black_katana_form`, so like the HD portrait it is not palette-bound), wiring in `arena.gd` (started by the `weapon_buff_started` event once, stopped by a restart). Tests: `tests/smoke_black_form_cutin.gd` (art and data present, timeline, starts once per event, freezes the core for its whole length and resumes, restart cancels, quiet skip without art; removing the freeze fails it) and `tests/capture_cutin.gd` (window-sized screenshots). Built by Claude Code with an Opus polish pass on the preview. Not done / judged by eye only: it replays every activation (no skip button), the pose art is painted and smooth next to the pixel sprites, the hero's own black-form sprite is still a plain darkening (no real black-form sprite art yet), and the banner's top corner covers part of the boss bar while it is up. Human review in play pending.

## Portrait centred, HP number removed (2026-10-19, NOT merged)

Human report: the profile portrait was off-centre and the number on the health bar was unwanted. The HP number is gone (the bar alone shows health). The portrait is now cut from a square centred on the whole head (crop 215,0,1500x1500 of the 2000 px source) and placed on the measured centre of the frame's circular opening (hole x16-58, y16-57 of the 208x80 art, drawn into Rect2(2,2,125,48): centre 24.54, 24.2; 26 px diameter), where it was 1 px left and the head was framed off-centre before (`Hud.PORTRAIT_CROP/CENTER/DIAMETER`). Checked on a screenshot only. The frame art itself is drawn at a non-integer 0.6 scale, so its pixels look uneven; a native-size frame would be sharper (not changed).

## Sharp UI text (2026-10-19, NOT merged)

Pixel font follow-up: with the human's approval Pixelify Sans (OFL 1.1, from the Google Fonts repository) was downloaded to `presentation/fonts/` (licence, README with hashes) and now draws titles, menus, names, sentences and credits at size 9; numbers, costs, cooldowns and the Z/X/C key letters stay in the built-in bold sans because the pixel font's digits and Z are ambiguous at HUD size (see the amendment in decision 0004). Credits name the font; `smoke_title` now checks the font files, the credit lines' widths and that nothing runs off the page. (In the pixel font a capital Z reads like a 2, which is why the key letters use the sans.) Human visual review pending.
Numbers in the pixel font (human's choice, they accept 5/S, 0/O and Z/2 look-alikes): everything in the HUD, title, controls and credits is now Pixelify Sans; numbers are bigger (HP 12 px, skill costs and cooldowns 12 px, the buff and hint boxes 10 px and taller). Decision 0004 amended; the clearer-sans mix described above is superseded.

Human report: the title, names, stats and profile looked blurry and too pixelated. Cause: stretch mode `viewport` rendered everything at 320x180 and scaled it 4x (5 px tall bitmap letters, a 25 px portrait). With the human's choice (option "Sharp UI text") the stretch mode is now `canvas_items` (decision `docs/decisions/0004-sharp-ui-text.md`, `AGENTS.md` rendering row updated): the HUD, title, controls and credits use a real font (built-in, emboldened, outlined, centred with measured widths) at the window resolution; the round portrait is cut from the original high-resolution `hero_portrait.jpg` and drawn smooth-filtered behind the frame; the title menu got bigger centred items with a highlight bar and the controls page a key column. Pixel art is untouched. Side effect: lines, polygons and circles drawn by code (beams, warnings, arcs) are now smooth instead of stair-stepped, and windowed screenshots are 1280x720. Full runner passes (`smoke_project` now checks `canvas_items`, `smoke_new_hero` the 200 px portrait, `smoke_title` the font coverage). Not done: keeping code-drawn world effects on the pixel grid (a SubViewport would do it), a pixel-style font (needs a downloaded font file: ask first), and the bitmap glyph table in `hud.gd` is now unused. Human visual review pending; `tests/capture_title.gd` and `tests/capture_result.gd` make the screenshots.

## Black Katana buff numbers set (2026-10-19, NOT merged)

The human chose: duration 600 ticks (10 s), cooldown 1800 ticks (30 s from activation), cost 50 Edge, attack speed x1.5, damage x1.4. They are in `core/tuning.gd` (`BLACK_KATANA_*`) and no longer placeholders in `docs/architecture.md`; the earlier "placeholder" wording in the entries below is superseded. Core and presentation suites pass with the new numbers; the feel is unplayed (cost 50 means two parries to afford it, and it competes with Moon Cleave's 80).

## Everything-list pass: tiles, save system, title screen (2026-10-19, NOT merged)

Done by Claude Code while Codex's limit was out (the human allowed Claude to do Codex's presentation work).
- **Tiles:** `tools/art/import_gemini.py` now also imports `Damaged_Ground` (`cracked_1-8`, `mossstone_1-8`) and `Transition` (`edge_dirt_1-8`, `edge_water_1-8`; the second transition file in `art/reference` is the same picture). Validator and build pass; **nothing in the game uses them yet** (the arena ground is still the quilted grass).
- **Save system (core):** `core/save_profile.gd`, `core/save_store.gd`, documented in `docs/architecture.md` ("Save system"); 14 new core tests (133 total: round trips, forgiving reads, backup fallback, clamping, impossible paths, the env override). Mutation checks: no backup fallback, best time always overwritten, negative counts accepted each fail tests. **Not covered by a test:** a crash in the middle of a write (the `.bak` is kept during the swap, but the window between the two renames cannot be observed from a test).
- **Title screen (presentation):** `presentation/menu/title.gd` + `title.tscn` is now the main scene: START, CONTROLS, CREDITS, QUIT, the saved record (victories, defeats, best time), controls page, credits page, W/S/arrows/mouse/gamepad navigation (new `menu_*` actions in `input_bindings.gd`). The HUD font gained `. , ' ( ) ! >`. The arena saves progress only when started from the title (so tests and the editor never write a save), shows time and best time on the result screen, and ESC returns to the title from the result screen. `tests/smoke_title.gd` (menu, pages, every character has a glyph, controls/credits cover every binding and audio creator, time format, arena save hooks) and `tests/capture_title.gd` (screenshots `art/build/arena_title_*.png`). The test runner sets `TOTOY_SAVE_PATH` to a throwaway file.
- **Placeholders the human must edit:** the credits say "THE OWNER" instead of a name and credit Gemini, Claude Code and Codex in general terms; the tagline and layout are mine.
- **Not done, needs a decision or art:** quest log (no quests exist), dedicated skill animation frames for Z/X/C (no art exists; placeholders from the attack frames remain), the Black Katana buff numbers (all `BLACK_KATANA_*` are placeholders), using the new tiles in the arena, a pause menu (ESC does nothing mid-fight), audio balance (needs the human's ears).

## Laser origin fixed in core; charge facing done (2026-10-17, NOT merged)

Follow-up (human report: the beam warning was hidden behind the golem): the red_shards warning is now drawn after the actors, so it shows over the golem's body where it leaves the chest (`arena.gd` `_draw_warning`); `smoke_boss_attacks.gd` saves `art/build/arena_shards_warning.png`.

Claude Code picked up Codex's unfinished work (Codex's weekly limit was reached; the human allowed Claude to continue in presentation for this). (1) Committed the charge facing correction and updated `tests/smoke_profile.gd` to the new convention (charge art faces left: a leftward charge is native, a rightward one mirrored). (2) The laser geometry gap from the previous note is closed: `core/tuning.gd` has `SHARDS_ORIGIN_OFFSET` (0, -30), the chest core measured from the golem2 frames; `core/boss.gd` aims the beam from that muzzle and starts all three warning/damage lines there, locked at commit; `TelegraphSnapshot.muzzle` exposes it; presentation (`arena.gd` `impact_origin`) now draws warning and beam from `tell.muzzle`. 6 new core tests (`tests/core/test_beam_muzzle.gd`, 119 core tests) and `smoke_boss_attacks.gd` now checks that the drawn core and the muzzle agree within 8 px and that the drawn beam is the damaged ray. `art/build/arena_shards.png` refreshed: the beams leave the boss's chest. Note: the animated core wobbles 1-3 px between frames; the muzzle is a fixed point, so the flash can differ from the drawn core by those pixels. Human visual/motion review pending.

## Charge facing correction; laser geometry gap (2026-10-17, NOT merged)

Human reported the charge faces backward and that the feet-origin laser warning disagrees with the chest-origin visual beam. Corrected the source-art convention: golem2_charge frames face LEFT, so rightward charges are mirrored and leftward charges remain native. The recovery pose preserves that orientation. Sweep mirroring is unchanged. Added real-core rightward charge coverage alongside leftward, checking both travel and recovery; refreshed arena_charge.png and added arena_charge_right.png.

Laser is NOT fully fixed: presentation moved its muzzle in be274c6, but core/boss.gd still constructs red_shards telegraph/damage lines from boss.position (feet). Moving the warning onto the cosmetic chest ray would no longer accurately mark the core damage capsule. The user's ownership rule keeps core with Claude. Needed core change: one authoritative chest/muzzle origin (configured in core tuning) used for red_shards aim, warning capsule and damage capsule, locked consistently through windup/strike, exposed in the snapshot. Then presentation should draw warning and beam from that same ray; measured sprite core stays cosmetic for muzzle art only. Never derive gameplay geometry from painted pixels. No core files changed in this fix.

Windowed left/right charge test and captures passed. Full regression pending. Human visual/motion review and Claude cross-review pending. Nothing merged.

## Moving charge effect and chest-core laser muzzle (2026-10-17, NOT merged)

Human reported charge visual bugs and requested lasers from the golem core. Charge previously stretched a small multi-clump dust sprite across the entire locked lane. It now draws an anchored native-size fx_charge frame behind the golem's current snapshot position, rotating with the travel direction and looping only while active. Existing dust traces still follow observed movement. It never paints the planned lane ahead as stretched dust, and UVs stay within the selected source cell.

Added per-frame core_anchors measured from the largest bright connected patch in the central torso. The measurement uses original atlas colours; frame anchors/mirroring convert the point to world space. All three laser rays now share that animated chest muzzle and keep their original reported floor endpoints and width in a separate cosmetic geometry object. No core snapshot is mutated, and hit/warning geometry, damage and timing are unchanged. Afterglow remains attached to the current painted core.

Found and fixed shared CPU image mutation while making the empowered/gold/white atlas variants: duplicate each source image before recolouring so source pixels remain available for core detection and effect texture extraction. No art source changes.

Regression coverage follows charge origins against moving body positions, checks native sprite length and atlas bounds, validates bright core locations in all six beam poses with mirrored anchors, and verifies beam visual endpoints/width plus unchanged input geometry. Targeted headless and windowed six-pattern tests passed after fixing legacy frames without ax fallback; refreshed arena_charge.png and arena_shards.png. Full python harness/checks/run_tests.py --worktree . passed Python tests, Godot import, core tests and every smoke suite. Human still judges motion/readability and sound; Claude cross-review pending; nothing merged.

## Windup-only warnings for every golem attack (2026-10-17, NOT merged)

Extended the owner's sweep warning behavior to every golem attack: TelegraphView.warning_visible now permits a warning only from start_tick through the tick before hit_tick. Both warning areas and imported gold/red markers already share that predicate, so slam, combo, sweep, stomp, charge and beam lose their warning overlay on their own strike tick. Actual dust, crescents, shockwave, charge and beam effects remain. Each combo hit keeps its independent windup warning until its own hit, even after the previous hit strikes. No core timing, geometry, damage or parry changes.

Updated the real six-pattern smoke to check warning presence throughout each live tell's windup and absence during strikes, then refreshed all boss attack captures. Windowed smoke and capture review passed. Full python harness/checks/run_tests.py --worktree . passed Python tests, Godot import, core tests and every smoke suite. Human still judges motion/readability; Claude cross-review pending. Nothing merged.

## Full sweep art and windup-only warning (2026-10-17, NOT merged)

Human requested an unclipped fully extended sweep and removal of its yellow indicator when the swing starts. Sweep impact now draws the entire source frame as an anchored rotated quad, with one common scale measured across the imported sequence and sized from the snapshot radius. It no longer clips the crescent to the cone boundaries. Peak frame3 lands exactly on hit_tick, followed by4/5/6 and brief breakup. Geometry/UV bounds remain separated so neighbouring atlas sprites cannot leak in. No generated source art edits.

The yellow sweep cone, boundary and gold marker are now windup-only: visible before hit_tick, hidden from hit_tick onward. Both area and marker share TelegraphView.warning_visible. Other attacks retain their existing cues. The full arc is cosmetic; core cone hit angle/radius, damage, timing and parry rules are unchanged.

Windowed six-pattern smoke passed with new full-frame/source-corner coverage, constant-scale, peak-on-hit, warning-boundary and cleanup checks. Captures: arena_sweep_warning.png, arena_sweep_strike.png and arena_sweep.png. Full python harness/checks/run_tests.py --worktree . passed Python tests, Godot import, core tests and every smoke suite. Human approves animation/readability; Claude cross-review pending; no merge.

## Golem sweep atlas sampling fix (2026-10-17, NOT merged)

Human reported the golem sweep had the same stray-slice appearance. Its imported art is intact, but the polygon UV mapping assumed a centred anchor and right-facing crescent. fx_sweep_6 has ax35 in a48px-wide cell, so the old forward UV reached x59,12px beyond the frame. Adjacent atlas fragments could leak into the sweep, while the actual left-facing crescent was mapped away from the attack.

Added bounded, testable effect_uvs: cone mapping uses the declared effect origin and available frame space, rotating the left-facing source crescent into the snapshot attack direction; every UV clamps inside its own frame. Other circular/ring impacts receive the same atlas bounds protection. Telegraph polygons, radius, direction, hit timing, parryability and core files are unchanged. No generated Gemini art was edited.

New smoke exercises all six sweep frames with right/left/up/down/diagonal attack directions, asserting no UV samples a neighbouring cell and the painted crescent faces the attack. Windowed six-boss-pattern smoke passed and refreshed arena_sweep.png plus the other pattern captures. Art validation and the full python harness/checks/run_tests.py --worktree . passed (Python tests, Godot import, core suite and every smoke suite). Human visual/motion review and Claude cross-review remain pending; nothing merged.

## Black Katana detached/clipped sword trail fix (2026-10-17, NOT merged)

Human screenshots showed a flat-topped partial slash floating above the hero. Confirmed an import bug: the already-centred80px slash canvas was passed through feet-baseline placement again, shifting it upward40px and clipping its upper half. Peak opaque bounds were(15,0)..(64,28) around anchor(40,40). Regenerated all six frames directly from the retained source with one centre placement: peak bounds now(15,11)..(64,68), full57px height. Import metadata updated. No art generation or new design was needed.

The overlay now mirrors with the rendered side-view hero instead of independently rotating toward vertical/diagonal aim. It renders in world coordinates with the actor's canvas transform. No slash during anticipation, late recovery, hurt overrides or frozen victory; actual strike and short follow-through retain the black trail. These are cosmetic changes only, no aim/hit/gameplay rule changes.

Smoke checks every slash frame is centred and not clipped, verifies peak height, and exercises actual core swings with up/down/left/right/diagonal aim, matching blade-side attachment and mirroring. It also checks premature windup, long recovery, hurt/victory and Moon charge overlays stay absent. Windowed smoke/captures and art validate/build/preview passed. Final python harness/checks/run_tests.py --worktree . passed Python tests, Godot import, core tests and every smoke suite with regenerated art and the new clipping regression. Human must review feel/motion; Claude cross-review pending. Nothing merged.

## Black Katana buff presentation integration (2026-10-17, NOT merged)

Built against Claude commit4fe0cc5 and the documented weapon-buff interface; no core/tools/harness changes. Right mouse (gamepad north/Y) sends a one-tick weapon_active_pressed intent. Activation is a free action and does not choose an attack pose. Normal swing frame lengths now use Player.scaled_ticks with the snapshot's locked attack_speed_mult for each combo phase; skills retain their existing cadence.

Imported18 new palette/hard-alpha sprites from the approved reference art: six back aura, six front aura and six black sword trails. Existing hero poses use a darker neutral/weapon palette while active, retaining skin and clothing identity; aura layers wrap every action including walk, dash, parry, damage and skills. The front aura is limited below the waist to preserve face/attack readability. Buffed dash afterimages also use the dark appearance. Aura uses continuous snapshot time across state changes. Final-fifth coverage fade derives from weapon_buff_ticks_left/hud.weapon_buff_duration, with only opaque or transparent pixels. Per-event deduplicated start/end sounds reuse retained CC0 recordings (seax unsheathe / whistle whoosh); short start/end wisps are cosmetic. Source import recipe is art/reference/black_katana_form/runtime_import.json. No old frames removed.

HUD beside the weapon shows RMB, snapshot Edge cost, remaining duration and cooldown, plus two rings from snapshot fractions. It hides the active panel for weapons with duration0. All BLACK_KATANA tuning values remain placeholders owned by core/design; none were copied into presentation. Screenshots: art/build/arena_black_active_hud.png, swing1/2/3, walk, dash, parry, skill, fading and expired.

New smoke covers right-click/held-input behavior, rejected activation, every requested aura/slash/actor frame across actions, real core three-swing scaled phase totals and six-frame coverage, locked speed after buff expiry, unchanged skill poses, pixel-alpha fade, snapshot HUD facts, no-active weapon hiding, expiry/death cue deduplication and restart cleanup. Art validate/build/preview, Godot import, targeted buff/skill smokes and windowed buff captures passed. Full python harness/checks/run_tests.py --worktree . passed Python tests, Godot import, the core suite and every smoke suite including the new weapon-buff suite. Godot warns that the oversized review contact sheet is downsized on import; the gameplay atlas is unaffected. Human must judge moving aura, sword trail appearance, sound mix and combat feel. Claude cross-review pending; no merge.

## Moon Cleave larger aura follow-up (2026-10-17, NOT merged)

Human still found the C aura too small and lacking effects. Increased its opaque cosmetic crescent from40 to64 pixels (about twice the hero height), with two smaller trailing crescent fragments, three energy streaks, eight moving sparks and a five-tick release star. All fragments follow projectile age, direction, position and already-travelled distance; they remain visible independently of player state. Removed the multiplied purple texture tint so the main aura retains its bright imported palette. Hit width remains the core snapshot width; no core change. Skill smoke now asserts the64px cosmetic minimum. Updated windowed captures include arena_skill_moon_projectile_ranged.png.

Windowed skill smoke/captures passed. python harness/checks/run_tests.py --worktree . passed Python tests, Godot import, the core suite and every smoke suite. Human still judges appearance and feel; Claude cross-review pending.

## Installed skill VFX and replacement release audio (2026-10-17, NOT merged)

Implemented the human's approved new sheets: 18 new fx_aspect2 frames, hard alpha, Totoy36 palette, centered anchors and fixed scale per skill. Import crop/threshold/scale metadata lives in art/reference/skills_v2/import.json. Previous sprites remain available. Z uses the gold crossing cuts; X uses cyan cutting ribbons during the actual active dash plus its observed ground trail; C uses the travelling crescent from independent skill attack snapshots and a larger cosmetic sprite wake. The bright C centre remains core-width. No collision, damage, timing, cooldown or core files changed.

The new CC0 Z metallic clash, X air cut and C electric aura audition recordings now play once per skill_released event, with their original source credits retained. Smoke assertions check the new recording paths. New screenshots overwrite arena_skill_*.png for review.

Passed: python tools/art/validate_art.py (411 sources / 413 built PNGs), build_art.py, preview_art.py; python harness/checks/run_tests.py --worktree . (Python tests, Godot import, core suite and every smoke suite); an additional headless skill smoke and windowed skill capture both passed. Inspected the Z impact, leftward X dash and independent C projectile captures. Human approval of appearance, sound and combat feel, and Claude's cross-review remain pending. Nothing merged.

Claude still needs to implement X passing through enemies in core: allow Gale Cut active movement through enemy solids while retaining arena bounds and actual travelled-corridor, once-per-target hits; restore normal collision on recovery/cancellation. Presentation cannot fix the reported blocking. Increasing C's actual damage width would also be a core design change; current larger outer art is cosmetic.

## New VFX concepts and different sound auditions (2026-10-17, NOT merged)

Human requested newly generated improved VFX and different found sound effects. Saved three new six-frame concept sheets in art/reference/skills_v2: stronger gold cross cuts, a straight cyan severing lane, and a large travelling crescent with trailing blades. These are raw concepts, not installed sprites: generated glow/partial alpha remains despite a cleanup attempt, so palette/hard-alpha/alignment/size import is still required after review. Existing gameplay art remains active.

Downloaded Vehicle/Jan Schupke's CC0 Tinysized SFX (new organic sword clashes/whooshes) and Brandon Morris/Augmentality's CC0 electricspell2 (submitted by HaelDB). Original selected files, credits, SHA256 manifest and processed Z/X/C audition WAVs are in presentation/audio/candidates. Preview order: Z metallic clash, X air cut, C electric aura. Different recordings from the active game set, not another mix of the same old samples. No game routing or core changes. Original archive and temporary offline decoder remain in ignored .godot cache only.

Validation: source licences checked on author pages; magic OGG decoded successfully in Godot; mono44100Hz16-bit preview WAV peaks/endpoints passed. Godot import checked. No full test rerun needed for these inactive reference/candidate assets; prior game tests unchanged. Human visual/listening selection pending. Nothing merged.

## Larger aura / dedicated skill sound follow-up (2026-10-17, NOT merged)

Human reports weak VFX/audio, X blocked by enemies, C aura too small. Existing explicit instruction keeps core with Claude. Presentation pass only: Moon has a40px minimum cosmetic outer crescent plus the bright blade rendered at the unchanged core width; longer trailing streak uses observed travel only. Gale's cosmetic ground cut is thicker and lasts36 ticks instead of18. No change to X collision, invulnerability, damage path or C hit width.

Added three distinct layered release WAVs from the retained credited CC0 recordings (per-layer provenance in sources.json), stronger release mix, clearer Moon preparation and music ducking for all releases. skill_release_preview.wav plays X,C,Z. Samples are mono44100Hz16-bit, peak0.86, faded endpoints; PCM checks passed.

Full `python harness/checks/run_tests.py --worktree .` passed Python/import/91 core tests/all smokes; art validation and windowed capture passed. Refreshed arena_skill_*.png show the larger aura. Human judges audio/visual fit; cross-review pending. No core/tools/harness edits and nothing merged.

Remaining core request for Claude: during active Gale only, bypass solid-enemy push-out so the dash can cross a target; keep arena clamps, swept travelled-lane hit tests and one hit per target, grant no i-frames, restore enemy collision on recovery/interruption. C's damage width is still20; raise MOON_CLEAVE_WIDTH to40 if the larger outer aura should be fully damaging. Presentation already derives its bright projectile size from that field and will follow the new width automatically. These mechanics are not claimed implemented here.

## Skill rework presentation integration (2026-10-16, NOT merged)

Updated presentation against core ca8a2d0 without editing core/tools/harness. Gale now anticipates using attack1 frames1-2, uses dash1-4 across the active dash, then attack1 recovery5-6; all timing reads current tuning. Traces/afterimages sample actual active-dash movement (including the final move into recovery), not the windup or the planned lane endpoint. Tests fund Gale with Edge and account for wall-stopped trails fading naturally.

Release sound and attached release VFX now require skill_released, deduplicated by attack_id until retry; no skill_active transition synthesizes a release. Moon's player-attached effect is only its hold. Live projectile effects read snapshot.skill_attacks position, direction, width and ticks_left, with no dependence on player state. Pixel textures are cached at the core width using nearest sampling and the original frame anchor; only cosmetic streaks follow the already-travelled distance. No projectile movement, hit checks or lifespan simulation was added to presentation. Projectile plans persist through player hits/death and disappear when core removes them. Restart clears release IDs and current attacks.

Verification: `python harness/checks/run_tests.py --worktree .` passed Python tests, import,91 core tests and all smoke suites. Extended smoke_skills_presentation covers active-phase animation boundaries, move-over-aim direction, no release from state transition alone, duplicate release events, cancelled holds, projectile width/position, flight independent of player movement, persistence after hit/death, expiry/retry cleanup and misses. Final focused headless run, normal-paced windowed captures and art validator passed. New arena_skill_gale_cut_mid_dash_left/up and arena_skill_moon_projectile_ranged/after_hit/after_death show the new rendering. Art/feel/audio approval and Claude cross-review remain pending; nothing merged.

Limitation inherited from core: once a victory/defeat result occurs, core freezes the world tick. A retained projectile is still drawn at the reported position on defeat; presentation does not invent further flight after the simulation stops. Automatic equipped-weapon swapping still needs its separate core snapshot identifier.

## Stronger skill readability; mechanical redesign reserved for Claude (2026-10-16, NOT merged)

Human requested X become a long lane-cut dash with higher cooldown/Edge cost, C become a ranged sword-aura projectile, and stronger Z/effects. Human explicitly chose to keep core with Claude and have Codex improve visuals plus describe mechanics in chat. No core/tools/harness edits or damage/resource changes in this pass. X is still the current short dash and C still melee until core supplies the new mechanics.

Visuals: Z has gold cross-cut accents and separate confirmed-contact cuts; X records only actual consecutive Gale windup positions for a bright ground blade trace and afterimages; C has a growing charge ring/converging sparks and a lit crescent edge. Strikes remain visible briefly into recovery before dissolving (cosmetic only); trail lifetime18 ticks. Cancelled charges vanish; result_ticks expire trails/contact accents after the simulation ends; retry clears trails. Longer release readability does not extend hit timing or reach. Moon charge/release pitch and level are distinct; Breaking Edge confirmed hits use heavier recorded contact sound.

Validation: `python harness/checks/run_tests.py --worktree .` passed Python, Godot import,77 core tests and all smoke suites. Extended skill fixture checks no invented travel at skill start, trace segment lengths, interrupted accents and result cleanup. Final normal-paced windowed playback passed after audio changes; updated arena_skill_*.png and new *_charged captures. Art validator passed. Human assesses effect readability/audio feel; cross-review pending. No merge. Core redesign instructions are provided in chat for the human to review and send to Claude.

## Approved Aspect effects integrated (2026-10-16, NOT merged)

Imported all 18 frames from the human-approved angular-burst / wind-ribbon / crescent sheet, retained as art/reference/aspect_effects_approved_v1.png with JSON crop/scale/ramp settings. New fx_aspect_breaking_edge_1..6 (64x64), fx_aspect_gale_cut_1..6 (80x40), fx_aspect_moon_cleave_1..6 (80x80) have centred ax/ay anchors, fixed scale per source row, Totoy36 colours and binary alpha. Existing generated Gemini sources remain untouched. Standard validator/build/preview rerun and atlas committed.

SkillEffects.plan reads only the player snapshot: windup frames1-2, strike peak3 exactly on first skill_active tick, recovery4-6 over at most12 cosmetic ticks, then no lingering effect. Moon holds its second frame through most of windup; Gale ribbons trail during movement. Effects orient using snapshot facing and render by their origin with world shake preserved. Interruptions/death/restart remove current-state effects with no queued release. Existing hero skill poses still reuse attack/dash art; no new hero pose sheet is claimed.

Audio: skill_started preparation uses existing credited recordings, release keys fire once at the first observed active tick (including misses), Moon release ducks music; confirmed attack_hit events alone produce hit sparks/impact sounds. Cancelled windups have no delayed release. No core timing, damage, cooldown or eligibility changes. No core/tools/harness edits.

Verification: art validator/build/preview, Godot import, `python harness/checks/run_tests.py --worktree .` (Python, 77 core tests, all smoke suites) passed. Extended smoke_animation catalogues the18 new names; skill smoke observes all6 frames per skill and tests peak/hit synchronization, centred anchors, cancellation, left/up aim, misses without hit feedback and duplicate-release prevention. Final headless fixture and normal-paced windowed --capture passed. Refreshed arena_skill_*.png plus gale_cut_miss_left/up captures show the result. Human judges visual/audio fit and gameplay feel; Claude cross-review pending. Nothing merged.

Automatic weapon-icon swapping remains blocked on an equipped-weapon identifier in the core snapshot; current hero visual_id/skill_id cannot identify future equipped weapons. Separate reusable frame and current-blade glyph are already present. No fake swapping or new rules were put in presentation. The approved VFX are now integrated; dedicated hero skill poses remain a future art task.

## Equipped blade icon correction (2026-10-16, NOT merged)

Replaced the generic straight sword shown in the HUD with a separate slim curved dark-steel blade, short guard and brown wrapped grip based on Hero_Attact1.png. New ui_weapon_frame_1 (48px) and ui_weapon_totoy_blade_1 (32px) are separate layers; the earlier combined sword icon is preserved. weapon_icon_key is currently set for the sword test set, not inferred from skill state. Future automatic swapping needs an equipped-weapon identifier from core; no weapon field exists yet, and no core edits were made. Generated reference plus crop/palette import settings retained in art/reference/totoy_weapon_layers_v1.*.

Validated/built/previewed art and imported Godot assets; smoke_animation, smoke_profile, smoke_skills_presentation and windowed skill capture passed. Refreshed arena_skill_*.png. Human reviews the weapon likeness/readability. Claude cross-review pending; nothing merged. The approved custom skill VFX remain unimported; Codex owns their presentation playback, while Claude owns core timing/results and importer tooling.

## Circular Aspect / weapon HUD (2026-10-16, NOT merged)

Implemented the human's drawn bottom-right arrangement: three 24x24 Aspect medallions arc around a larger 48x48 sword medallion. Stone/teal circular frames and four icon sprites come from the new generated skill_medallions_v1 reference; alpha/crops/resampling are recorded in its JSON. New sources ui_aspect_breaking_edge_1, ui_aspect_gale_cut_1, ui_aspect_moon_cleave_1 and ui_weapon_sword_1 use Totoy36 and binary alpha. Existing Gemini sources unchanged; atlas/contact sheet regenerated with the standard tools.

Replaces the rectangular skill strip. Z/X/C badges, Edge costs, snapshot cooldown numbers/rings and Breaking Edge ready indication remain. Hover shows skill name, cost and status. All sprites draw at native size (integer scale). The sword is the current test weapon; this does not implement Aspect equipment/passives or weapon switching. Core unchanged.

Validation: validate_art -> build_art -> preview_art passed; final validator passed (373 sources/375 built PNGs). `python harness/checks/run_tests.py --worktree .` passed Python tests, import, 77 core tests and every smoke suite. Profile smoke checks icon presence/native size, viewport containment and non-overlapping circular sockets. Windowed skill captures passed cleanly; refreshed arena_skill_*.png show ready and cooldown HUD. Human approves visual size/readability and feel; Claude cross-review pending. Nothing merged. The large review contact_sheet exceeds Godot's texture-height limit and is downscaled by its importer; the actual game atlas and original PNG contact sheet are unaffected.

## Sword skill presentation (2026-10-16, NOT merged)

Z/X/C send one-tick skill intents 1/2/3 with mouse aim. Skill snapshots select placeholders: Breaking Edge uses attack3 phases (1-2/3-4/5-6); Gale Cut uses dash1-4 for windup then attack1 active3-4/recovery5-6; Moon Cleave uses attack3 with frame2 held through most of windup. All phase durations read core tuning. HUD shows three key/name cards, snapshot cooldowns, tuning Edge costs and the snapshot retaliation-window ready label. skill_started plays a recorded cue; Moon Cleave confirmed hits get heavy sparks. Existing counter/dash/slash atlas effects are temporary skill effects; approved concept sheet is not imported. No core edits.

Needed art: dedicated stepping retaliation, directional dash-cut and charging/heavy-release hero poses with anchored windup/active/recovery frames; three distinct skill icons; import/clean/anchor the approved Breaking Edge angular burst, Gale Cut straight ribbons and Moon Cleave ring/crescent effect sequences. Current skill art requests all resolve. No new core fields needed for this scope.

Verification: `python harness/checks/run_tests.py --worktree .` passed Python tests, Godot import, 77 core tests and every smoke suite. New smoke_skills_presentation covers actual skill phases/hits, all requested frame/effect existence, phase boundaries, Moon hold, key edges and aim, start audio, rejected-input silence and HUD values. Windowed --capture also passed and saves arena_skill_*.png. Final render layering check passed in the windowed fixture. Human animation/audio feel, readability and fun remain unjudged. Claude cross-review remains pending; nothing merged.

## Harder boss and parryable sweep (2026-10-16, NOT merged)

Human explicitly requested harder boss combat and parryable sweep. Core changes for this request: 380 HP, faster approach, shorter cooldowns/recoveries, one-second posture-break opening. Sweep now has gold kind (legacy red_sweep identifier retained), with both parry qualities tested; other red attacks stay dodge-only. Warning/hit geometry and windups unchanged. Presentation colours sweep effects gold, and the laser sound replaces the sword-clash layer with air rush/stone rumble. Details and tuning are in architecture.md. Human playtest and cross-review remain pending; no claim of fun or balanced difficulty.

## Black Katana right-click buff in core (branch `agent/art/gemini-import`, 2026-10-17, NOT merged)

`weapon_active_pressed` (right click) starts a timed buff of attack speed and damage: free action in any state but dead, costs Edge, own cooldown, no refresh while running, persists through movement/attacks/dashes/parries/skills/damage, ends on expiry or death. Snapshot: `player.weapon_id`, `weapon_buff_active`, `weapon_buff_ticks_left`, `attack_speed_mult`, `hud.weapon_buff_*`; events `weapon_buff_started`/`weapon_buff_ended`. Speed scales normal swing phases (`Player.scaled_ticks`), damage scales swings and skills; both are locked per swing/release. **Duration (480), cooldown (1200), cost (30 Edge), speed (x1.35) and damage (x1.25) are placeholders** pending design decisions. Interface and the presentation to-do list are in `docs/architecture.md` ("Weapon active"). 15 new tests (113 core tests); mutation checks (no speed scaling, damage clearing the buff, refresh allowed, speed not locked, skills ignoring the bonus) each fail tests. Presentation must now size swing animations from `attack_speed_mult` (Codex).

## Gale Cut passes through enemies (branch `agent/art/gemini-import`, 2026-10-17, NOT merged)

During `skill_active` Gale Cut no longer collides with the boss (arena walls still stop it); damage is still along the travelled corridor, once per target. The tick the dash ends or is interrupted the boss is solid again and a player left inside it is moved to the nearest free spot (forward first, then around the boss when a wall blocks), so they cannot end stuck. `core/game_core.gd` now splits `_clamp_to_arena`, skill resolution, then `_separate_from_boss`. Tests (98 core): pass-through with full 120 px, one hit per pass, ending inside the boss, ending inside the boss next to a wall, wall stops (all four walls and with the boss on the way), solid windup, collision restored afterwards, interruption inside the boss. Mutation checks (no pass-through, pass-through lasting into recovery, no free-spot search) each fail tests.

## Skill rework in core (branch `agent/art/gemini-import`, 2026-10-16, NOT merged)

Requested rework: Gale Cut (X) is an aimed dash of about 120 px that damages along the actually travelled corridor (18 px lane, once per target per cast, 35 Edge, 300-tick cooldown, no i-frames); Moon Cleave (C) releases a piercing sword-aura projectile (140 px at 4 px/tick, 20 px wide, once per target, 80 Edge kept) that outlives the player's state and spawns nothing if the hold is interrupted; Breaking Edge (Z) keeps its parry window and cost but is faster (3-tick windup/step) with one confirmed hit and 55 posture. Skills now go where the player MOVES (move input, then aim, then facing): the earlier version used the mouse aim, which looked random while walking. New `core/skill_attack.gd`; `snapshot.skill_attacks` (id, shape, position, direction, start/end, width, lifetime, hit targets), `skill_released` event, `attack_hit` carries `skill_id` and `attack_id`. Documented in `docs/architecture.md`. 91 core tests (about 37 skill tests: direction priority, lane and projectile boundaries, swept collision against tunneling, interruptions, Edge spending, once-per-target, snapshots/events); mutation checks (aim beating move, no once-per-target, endpoint-only collision, release at press) each fail tests. **The full runner is red on purpose-visible grounds:** `tests/smoke_skills_presentation.gd` fails: it presses X without Edge (now 35) and presentation draws the Gale Cut trail from windup movement (now in `skill_active`). Both are Codex-side fixes (described in the architecture doc). Unplayed; all numbers are the requested starting values or guesses.

## Sword skills in core (branch `agent/art/gemini-import`, 2026-10-16, NOT merged)

Breaking Edge (1, after a successful parry, spends Edge, forward step, high posture), Gale Cut (2, dash toward the aim then a quick cut, cooldown, no i-frames) and Moon Cleave (3, long hold, wide arc, biggest damage and Edge cost, long uncancellable recovery), as the first test skills toward the Aspect system. Core: `core/player.gd` (`skill_*` states, `skill_id`, cooldowns, `retaliate_ticks`), hit resolution in `core/game_core.gd`, numbers in `core/tuning.gd`, `skill_started` event, snapshot fields (`skill_id`, `hud.skill_cooldown_ticks`, `hud.retaliate_ticks_left`), documented in `docs/architecture.md` ("Sword skills"). 22 new tests in `tests/core/test_skills.gd` (77 core tests); mutation checks (no parry-window gate, free skills, no cooldown, no one-hit guard) each fail tests. **Not done:** Z/X/C key bindings, `skill_*` art and drawing, HUD and sounds (all presentation, Codex); the focus meter and Aspect slots from the design doc are not built (skills use Edge for now). Unplayed: all numbers are guesses.

## Sword combo in core (branch `agent/art/gemini-import`, 2026-10-16, NOT merged)

Requested by Codex's task notes. `core/player.gd` now has a three-swing combo (`combo_index` 1-3, snapshot field `player.combo_index`, `attack_hit` event carries it). Buffer: an attack press in the last `COMBO_BUFFER_TICKS` of recovery chains with no idle gap; a press within `COMBO_GRACE_TICKS` after a swing still chains; resets on damage, dash, parry (press or success), death, grace expiry and after swing 3. One hit per swing is kept (`attack_hit_done`). Numbers (per-swing windup/active/recovery, damage and range multipliers, buffer, grace) are in `core/tuning.gd` as `SWING_*` and `COMBO_*`; they are first guesses. The older `ATTACK_*_TICKS` constants are now swing 1's values. Documented in `docs/architecture.md` ("Sword combo"). 16 new tests in `tests/core/test_combo.gd`; mutation check: removing the damage reset, the dash reset or the duplicate-hit guard each fails tests. Verified: `run_tests.py` all suites pass (54 core tests). **Not done:** presentation still needs to pick `hero2_attack<combo_index>` frames (Codex); not played, so the feel and numbers are unjudged.

## Gemini art import, step 1 (branch `agent/art/gemini-import`, 2026-10-16, NOT merged)

The human's 53 Gemini PNGs are in `art/reference/`. `tools/art/import_gemini.py` (Claude Code) keys the noisy magenta by colour distance, cuts the equal-cell grids and writes anchored sprites: `hero2_<state>_right_<n>` (idle 4, walk 6, hurt 4, victory 6, dash 4, attack1/2/3 6 each, parry 6; about 32 px tall) and `golem2_<state>_<n>` (idle 4, walk 6, slam, sweep, stomp, charge, beam 6 each, staggered 4, hurt 4, roar 6, death 8; about 48 px tall; file Swift = sweep, Stamp = stomp). It also replaces the tile sets with 16 variants each of `grass_`, `dirt_`, `stone_`, `water_` (area-averaged from the painted 4x4 sheets, not marked seamless: the human judges the repeat). The old `totoy_*` and `mossbound_colossus_*` frames are untouched.
- **Verified:** validator, build, 57 Python tests, `run_tests.py` (import, core tests, all smoke suites) pass.
- **Step 2 (same day):** effects (`fx_slam`, `fx_stomp`, `fx_sweep`, `fx_dust`, `fx_charge`, `fx_cracks`, `fx_beam_start/body/end`, `fx_hit`, `fx_counter`, `fx_parry`, `fx_slash_small/big`, `fx_dash`, `fx_flash`, `fx_heal`; each `_<n>`), UI (`ui_warning_gold/red_<n>`, `ui_icon_edge/dash/parry_1`, `ui_profile`, `ui_boss`) and props (`prop_nature/ruins/small/wall_<n>`) are imported by the same tool. Effects keep red and gold; their anchor is the effect origin (cell centre; sprites are padded so the anchor lies inside); props anchor at the bottom centre. All grids matched the prompt pack (my first projection probe only merged touching frames). Each sheet has one scale (largest frame = a target size in `EXTRA` in `import_gemini.py`: slam/stomp 96 px, beam body 96 wide), so sizes are guesses for presentation to scale at runtime.
- **Not done:** presentation does not use any of the new frames yet (Codex: switch `animation.gd` to `hero2_*`/`golem2_*`, effects, HUD frames, props; then drop the old frames); the transition tiles and `Damaged_Ground` and `Golem_Design` sheets are not imported (no game code uses edge tiles yet).
- **Not judged:** thin sword blades sometimes break at the tip at this size (one detached blade piece in an attack1 frame); the new grass/stone tiles show visible repeats; the human approves on the contact sheet.

## Stage 2: the harness (branch `agent/harness/stage2`, 2026-10-16)

Built `harness/` as specified in `docs/HARNESS.md` (usage and learned facts are at the top of that file): `router.py` (`run` with `--dry-run`, `--label`, `--tier`, `--task`; `list`; `cleanup`), `config.json` (rules, keywords, models, tiers, agent commands, checks), `lib/` (labels, tiers, ownership, git worktrees, agent runner, review parsing, check runner, run log, task files, the run loop), `checks/` (ownership, art validate and build, Python plus Godot test suites), `prompts/` (builder and reviewer templates). **Verified:** 40 new Python tests (`tests/harness_tests`: routing logic, and the whole loop with stub agents in a throwaway git repo: pass, check failure with escalation, ownership retry on the same tier, reviewer fail, invalid review JSON, timeout, no changes, exhausted rounds, daily cap, cleanup keeping the branch) and a mutation check (breaking escalation and breaking ownership each make tests fail); the real `claude -p` (haiku) and `codex exec` (gpt-6-luna, read-only) command lines each answered a trivial prompt through the runner; the real check scripts ran against a real worktree.

**One real run was done (2026-10-16, run f7399340):** label `tests`, light tier, Codex `gpt-6-luna` builds, Claude `sonnet` reviews, real checks including all Godot suites. It ended in a PASS on round 2: round 1 (gpt-6-luna) changed nothing because Codex's sandbox could not start a shell (the Codex desktop app was open; the runner retried 4 times); the harness then escalated to `gpt-6.1-sol`, which added one test to `tests/core/test_player.gd` (the missed-parry-blocks-dash-and-attack test; it was written without Codex being able to run anything, but the harness's own checks ran it: 39 core tests pass, and breaking the behaviour makes it fail). The Claude reviewer passed it with two low comments and said it had not run Godot (it is read-only). The result is on branch `agent/tests/add-one-headless-godot-core-test-to-test` (commit 579823a), **not merged**; the human decides. The run exposed three harness bugs, now fixed with regression tests: worktrees nested inside the worktree folder when the harness runs from a worktree (now resolved against the main checkout), unreadable check names in the log, and a failed Codex sandbox being treated as a capability failure (it is now logged as `sandbox_failed` and does not escalate the model).

**Still not done:** a real run of a bigger task; pull requests (the repo has no remote); CI; Graphify; an Obsidian vault setup. Closing the Codex desktop app before real Codex runs avoids the sandbox failure.

## Done (Stage 1)

- Git repo, folder layout, `.gitignore`, `.gitattributes` (LF for text files, binary PNGs).
- `AGENTS.md` (self-contained shared rules, roles, fixed decisions, commands), `CLAUDE.md` (`@AGENTS.md`).
- `docs/GAME_DESIGN.md` (the owner's design draft, unchanged), `docs/architecture.md` (first draft of the core/presentation interface), `docs/ROUTING.md`, `docs/HARNESS.md`, `docs/decisions/0001-stage1-setup-choices.md`, empty `harness/` skeleton.
- `project.godot`: 320x180 base, window 1280x720, stretch `viewport` + `integer`, nearest filter, pixel snapping, `gl_compatibility`.
- `art/palette.json`: **Totoy 36** (on branch `agent/palette/totoy36`, approved 2026-10-15; replaces DB16, see `docs/decisions/0002-totoy36-palette.md`). Gold and red are reserved for combat cues; the validator rejects them in tiles. Existing placeholder art was remapped; Codex has not yet redrawn the terrain with the new palette. The obsolete DB16 branches `agent/tile/terrain-redo` and `agent/tile/grass-polish` were deleted at the human's request. Current Codex result: branch `agent/tile/terrain-v2` (18 tile variants on Totoy 36, built by Codex `gpt-6.1-sol` from the human's references), merged with the palette branch; waiting for the human's review. Not merged anywhere.
- Art tools in `tools/art/`: build (PNGs, atlases, `tileset.tres`), validator, contact-sheet preview. Placeholder art: `grass`, `dirt`, `stone`, `water` tiles and `totoy_idle_down` (16x24).

## Combat core slice (branch `agent/logic/combat-core`, 2026-10-15)

`core/` now holds a headless, deterministic combat slice: the player (sword, dash with i-frames, gold parry with perfect/early quality, Edge) against the Mossbound Colossus (gold slam, red sweep, red shards, posture break with a 120-tick counter window, phase 2 at half health), with victory/defeat. Interface and usage: `docs/architecture.md`. All numbers: `core/tuning.gd`. Run the 26 core tests with `& $godot --headless --path . --script res://tests/run_tests.gd`. Decisions: `docs/decisions/0003-core-test-runner-and-preload.md`.

**What this does not tell us:** nobody has played it. There is no scene, input mapping or drawing yet (that is `presentation/`, Codex's area), so whether the parry window, boss timings and damage feel fair or fun is unknown. The numbers in `tuning.gd` are first guesses. Only the logic is tested (including: warning area equals hit area, aim locked at commit, determinism).

## Round 4: the human's own reference art for the hero (same branch, 2026-10-16)

The human sent a portrait (`art/reference/hero_portrait.jpg`) and a side-view sprite sheet (`art/reference/hero_sheet.jpg`) and asked to follow that character design and animation, use the portrait in the upper left, use the sheet for animation, character design, the sword swing effect and the dash, remove the black background behind the boss name, remove the bottom control tutorial, and polish design, UI and effects.
- **Import (Claude Code, `accb623` + this commit):** `tools/art/import_reference.py` cuts the poses out of the sheet (the baked-in checkerboard is keyed out; the enemy in the parry-clash frame is cropped away), shrinks them (area average, scale 8.6 so the hero is about 30 px tall next to the 44 px boss), snaps every pixel to the Totoy 36 palette with hard alpha, adds a 1px ink outline and writes `art/src/totoy_*.txt` with an `# anchor:` (feet). Only the right-facing side view exists, so all directions use it (mirrored for left); frames: idle 2, walk 4, dash 1, attack windup 1 / active 2 (with the painted blue-white slash arc) / recovery 1, parry 3 (the third has the painted spark; gold allowed there only), parry recovery 1, dead 3, plus a 48x48 portrait. The old down/up frames and hip-sheath art are gone.
- **Pipeline:** sprites can declare `# anchor: x,y`; `sprites.json` now carries `ax`/`ay`.
- **Core (Claude Code):** `result_ticks` (snapshot field) keeps counting after the fight ends so the fall animation can play although the simulation is frozen (2 new tests, 38 total). One line in `animation.gd` uses it for the dead state (small fix in Codex-owned code, a follow-up of that core change).
- **Presentation (Codex):** frames placed by anchor with mirroring around the anchor, persistent facing flag, the runtime slash crescent and draw streak removed (the art has the arc), dash speed lines and ghost copies, a bigger circular portrait in the upper left with the health/Edge/dash bars, the boss panel without a black box (outlined crimson name, BOSS tag, health and posture bars), the bottom controls hint removed, bars with highlights and a trailing damage ghost, punchier hit sparks, new smoke tests (`smoke_new_hero.gd`).
- **Provenance, honestly:** Codex's shell failed at startup in all 4 attempts and much of the work was already in the worktree. Claude Code reran everything: validator, art build, Python tests, Godot import, `run_tests.gd` (38), all `smoke_*` tests, a 120-frame main-scene run: all pass. Screenshots `art/build/arena_new_*.png`. (`smoke_capture_hero.gd` and `smoke_hero_capture.gd` are windowed capture scripts from earlier rounds, not tests; the first exits with "windowed renderer required" when run headless.)
- **Not judged:** how the animation feels in motion, and whether the hero reads well at about 30 px (he is dark against the grass). The hero is a side view even when he attacks up or down. The large painted reference art loses detail at this resolution; a higher base resolution (for example 640x360) would keep much more of it, but that is a fixed project decision the human would have to change.

## Round 3 feedback: glitching hero, profile like the reference, boss name (same branch, 2026-10-16)

The human reported the hero "bugging and glitching", sent a reference image for the player profile, and asked that the boss name follow the boss's head, drop the word POSTURE and become small, crimson red with a BOSS tag.
- **Glitch (Claude Code, `9b0bb97`):** found with a windowed debug capture of the hero walking in four directions. Mirrored (left-facing) sprites were drawn one full sprite width to the right of the shadow because the destination rect was shifted by the width on top of the flip. Fixed in `arena.gd`; verified with the same capture. (A small bug fix in Codex-owned code, done at the human's request.)
- **Profile (Codex):** round portrait with an ornate frame at the upper left, a long teal health bar with a vine-like dark frame wrapping from the portrait, thin lilac Edge and sky dash bars under it, HP number on the bar. Level badge and star/coin counters from the reference were left out (the game has none). Health is teal on purpose: red is reserved for combat tells; easy to change if the human wants red.
- **Boss panel (Codex):** small crimson name with a BOSS chip, a thin health bar and a thin posture meter under it with no POSTURE text. The panel follows the boss's head via a per-frame head anchor computed from each frame's opaque pixels (`presentation/arena/head_anchors.gd`), mirrored frames handled. Claude Code widened the panel from 96 to 104 px because the 18-letter name overflowed its right edge.
- **Provenance, honestly:** Codex's shell failed at startup in all 4 attempts and its report says it worked through Node child processes; the work was largely in the worktree already. Claude Code reran everything: validator, art build, Python tests, Godot import, `run_tests.gd` (36), `smoke_project`, `smoke_arena`, `smoke_animation`, `smoke_effects`, `smoke_boss_attacks`, the new `smoke_profile`, a 120-frame main-scene run: all pass. Screenshots: `art/build/arena_hud2.png`, `arena_bossbar2.png`, `arena_profile2.png`.
- **Not judged:** how the HUD feels in play and whether the frame matches the reference closely (the reference was not visible to Codex; it worked from a written description). The vine ornament has little room at this size.

## Round 2 feedback: waist sword, hero look, white flash, new HUD (same branch, 2026-10-15)

The human said: the sword should be at the waist (so the draw looks cool), the character looks off, add a white flash when taking damage, put the boss health above the boss with the name on top and posture under the health, and add a character profile in the upper left (a circle with health, Edge and dash).
- **Hero:** all totoy_* frames redrawn on a 32x32 canvas with a hip sheath (draw starts at the waist), lighter robe tones and a cream trim; new `totoy_portrait` (face shot) for the HUD. Same frame counts as before (54).
- **White flash:** player flashes white on damage then blinks while hurt-invulnerable (not during the dash); boss flashes on each hit (longer on counters). Pixel-exact white silhouettes, no screen tint.
- **HUD:** the boss panel now floats above the boss (name, health, posture under it, counter-window indicator); the bottom bars are gone. Upper left: a round portrait with concentric rings (health teal outer, Edge lilac middle, dash sky inner) and an HP readout. Interpretation note: "boss health in the top of the boss" was read as above the boss's head; the previous version put it at the top of the screen.
- **Provenance, honestly:** Codex's shell failed at startup in all 4 attempts and reported no changes, but the worktree contained the new work (written by a process I cannot identify). Claude Code reran everything: validator, art build, Python tests, Godot import, `run_tests.gd` (36), `smoke_project`, `smoke_arena`, `smoke_animation`, `smoke_effects`, `smoke_boss_attacks`, a 120-frame main-scene run: all pass. Screenshots: `art/build/arena_hud.png`, `arena_hero2_idle.png`, `arena_hero2_draw.png`, `arena_hero2_slash.png`, `arena_flash.png`, `arena_bossbar.png`.
- **Honest assessment:** the hero art is still weak. The torso reads as a pale striped shirt, and the waist sword reads as a curved hook in idle poses; at 32x32 it is still not obviously a sheathed sword. Hand-written text-grid art from an LLM is the known weak spot of this pipeline (see `AGENTS.md`). A real fix probably needs hand-made or commissioned sprites that the human supplies or approves as PNG in the palette; the pipeline can take them (validator + build). Not judged: motion, and whether the white flash and HUD feel right.

## Hero redesign, sheath draw and parry (same branch, 2026-10-15)

The human asked for a hero in the spirit of Asta (Black Clover), a sword that is drawn from a sheath, and a better parry.
- **Design (Codex, original, inspired by that spirit):** spiky ash-blond hair, fierce face, dark sleeveless robe with a short cape, teal wrist bands, a large dark sword in a sheath across the back. No emblems or copied outfit; no gold or red on the hero (reserved for combat tells). Still 16x24. 54 frames: per direction (down, up, right; left mirrors right) idle 2, walk 4, dash 2, parry 3, parry_recovery 1, attack_windup 2, attack_active 1, attack_recovery 2, dead 1. Frame table and ticks per frame: `presentation/arena/animation.gd`.
- **Sword draw:** sheathed on the back at rest; windup = hand to the hilt then half-drawn, a draw streak at the windup-to-active transition, then the slash and a flick back toward the sheath.
- **Parry:** three guard frames with a glint along the blade, a whiff puff, and on `parry_succeeded` sparks, ring, radial lines, screen flash, shake and a boss recoil puff (perfect clearly bigger than early).
- **Core:** `ATTACK_WINDUP_TICKS` is 7 so the draw has time to read (no other core change in this step).
- **Provenance, honestly:** the work was in the worktree when Codex's last attempt opened it (shell failed at startup in all 4 attempts; Codex's report says it ran checks through Node child processes). Claude Code reran everything: validator, art build, Python tests, Godot import, `run_tests.gd` (36), `smoke_project`, `smoke_arena`, `smoke_animation`, `smoke_effects`, `smoke_boss_attacks` and a 120-frame main-scene run. All pass. Screenshots: `art/build/arena_hero_idle.png`, `arena_hero_draw.png`, `arena_hero_slash.png`, `arena_hero_parry.png`, `arena_parry_spark.png`.
- **Not judged:** whether he looks like what the human wants (the sprite is only 16x24 and dark against the grass; the half-draw and resheathing have little room at this size), and how the draw and parry read in motion.

## Boss patterns and boss animation (branch `agent/logic/boss-patterns`, 2026-10-15)

The human noticed the golem had no swing animation and asked for more attack patterns.
- **Core (Claude Code, `9d3f152`):** three new attacks: `red_stomp` (new `ring` telegraph shape; the inside is safe), `gold_combo` (two parryable slams; phase 2 only) and `red_charge` (a lane the boss body travels along; phase 2 only). Phase 1 picks from slam, sweep, shards, stomp; phase 2 from all six. Player attack windup 5 -> 7 ticks (room for a draw animation). 9 new tests, 36 total, mutation-checked. Interface: `docs/architecture.md`.
- **Presentation and art (Codex):** about 24 new Colossus frames (sweep: 3 windup + 4 strike frames and a recover; slam, shards, stomp, combo and charge with 3 windup and 2 strike frames each), a motion arc for the sweep, dust at slam impacts, the stomp ring warning with a marked safe zone and expanding shockwave, charge lane and dust trail, plus updated `animation.gd` and tests. Screenshots: `art/build/arena_sweep.png`, `arena_stomp.png`, `arena_combo.png`, `arena_charge.png` (also slam and shards).
- **Provenance, honestly:** Codex's shell failed at startup in all 4 attempts and the work was already in the worktree (written by a process I cannot identify; its final report says existing logs reported passing checks). Claude Code reran everything: validator, art build, Python tests, Godot import, `run_tests.gd` (36), `smoke_project`, `smoke_arena`, `smoke_animation`, `smoke_effects`, and a 120-frame headless run of the main scene. One small bug was found and fixed by Claude Code in a Codex-owned file under the human's earlier exception for small syntax fixes: a one-tab indentation error in `tests/smoke_effects.gd` (line 140). After that all pass.
- **Not judged:** motion quality (only stills reviewed; Codex itself flags the sweep strike as brief) and whether the new attacks feel fair. Phase-2 attacks were only exercised by forced scripted attacks, not by a real fight.

## Effects, controls and retuning (branch `agent/ui/effects-controls`, 2026-10-15)

After playing the animated arena the human asked for: red laser light and a sword swish, new controls (attack = left click, dash = Shift, parry = Space), a slower character and a shorter dash.
- **Tuning (`core/tuning.gd`, Claude Code):** `PLAYER_SPEED` 1.5 -> 1.0; dash 10 -> 6 ticks and 56 -> 30 px; dash i-frames now run on their own 8-tick counter (so the short dash keeps a forgiving window); `SWEEP_WINDUP_TICKS` 42 -> 54 so the red sweep can still be walked out of at the slower speed. The core tests caught both the sweep and the dash-timing consequences; 27 tests pass.
- **Presentation (Codex):** `input_bindings.gd` (new controls, mouse-aimed swing), `combat_effects.gd` (red laser beams with cream core, red body, flicker, muzzle flash, floor glow and afterglow; red sweep flash; sword glint/crescent/trail; hit sparks; counter shake), walk and dash animation cadence retimed, HUD hint updated, `tests/smoke_effects.gd`, `tests/capture_effects.gd`. Screenshots: `art/build/arena_beam.png`, `art/build/arena_slash.png`.
- **Provenance, honestly:** as before, Codex's sandbox shell failed at startup in all 4 attempts and the implementation was already in the worktree when its final attempt opened it (written by a process I cannot identify; the human may be running Codex too). Claude Code reran everything: validator, Python tests, `run_tests.gd` (27), `smoke_project`, `smoke_arena`, `smoke_animation`, `smoke_effects`: all pass. A stray `Godot/` folder (Godot settings and logs written into the worktree) was deleted and is now git-ignored.
- **Not judged:** how the effects feel in motion. In the swing screenshot the crescent is small and thin; the red beams read strongly. Nobody has verified the mouse aim by playing (only that the bindings exist).

## Animation (branch `agent/animation/arena-anim`, 2026-10-15)

The human played the arena and said it lacked animation. About 60 frame sources exist now (Totoy: idle, walk, dash, parry, attack windup/active/recovery, dead in down/up/right with left mirrored; Colossus: idle, windup and strike per attack, recover, posture_broken, dead), plus `presentation/arena/animation.gd` (frame table; frames chosen only from the snapshot) and `tests/smoke_animation.gd`. Convention: `AGENTS.md` section 5.

**How it was made, honestly:** Codex's sandbox shell kept failing (`helper_unknown_error`, caused by Codex's own `node_repl.exe` locking a file the sandbox setup validates; `--disable` flags and 6 retries did not fix it). Files appeared in the worktree at 9:13-9:35 PM from a process I cannot identify (the human may have run Codex in their own terminal). Nothing was run or reviewed by its author. **Claude Code verified it afterwards and, with the human's one-time permission, fixed a parse error in Codex's files** (the constant `Animation` shadowed Godot's native `Animation` class; renamed to `ArenaAnimation` in `arena.gd` and `tests/smoke_animation.gd`, nothing else changed). After that: validator, Python tests, `run_tests.gd` (26 tests), `smoke_project.gd`, `smoke_arena.gd`, `smoke_animation.gd` (all frames exist, no missing frame in a scripted fight), a 120-frame headless run (0 script errors) and the windowed capture all pass.

**Not judged:** whether the animation looks good or reads well in motion (only still frames were reviewed: consistent silhouettes and colors, no gold or red on the boss). Weak spots seen: windups differ only slightly from idle, and Totoy's `dead` frames look like standing poses, not a fall. Sound is still absent.

## Playable arena (branch `agent/ui/arena-slice`, 2026-10-15)

Codex (`gpt-6.1-sol`) wrote `presentation/arena/` (scene, input bindings, telegraph drawing, HUD, effects, silent sound hooks) and a placeholder 48x48 Colossus sprite; `project.godot` now runs `res://presentation/arena/arena.tscn` at 60 physics ticks per second. **Codex's sandbox shell failed again mid-task, so it could not run anything; Claude Code ran every check afterwards**: art validate/build/preview, Python tests, Godot import, `run_tests.gd`, `smoke_project.gd`, the new `tests/smoke_arena.gd`, a 120-frame headless run of the main scene, and the windowed `tests/capture_arena.gd`, which wrote `art/build/arena_preview.png`. All exit 0. Presentation holds no game rules (it reads `Tuning` only to draw F1 debug circles).

**To play:** open the project in the Godot editor and press F5, or run `C:\Tools\Godot\Godot_v4.7.2-stable_win64.exe --path .` from the project folder. Controls (changed 2026-10-15 at the human's request): WASD/arrows move, **left mouse click attack (swings toward the cursor), Shift dash, Space parry**, R restart, F1 debug overlay; gamepad: left stick, west/south/east buttons for attack/parry/dash. (This line describes the older arena section; the current controls are these.)

**Not done / not judged:** nobody has played it, so fight feel, readability of the warnings and the look are unjudged. Only `totoy_idle_down` and `mossbound_colossus_idle` frames exist, so other states use an idle fallback with tints and log one warning per missing frame name. No sound yet. Interface gaps Codex reported: no unconditional slam-impact event (the shake on slam is inferred), collision radii for debug drawing are read from `core/tuning.gd`, and the counter-window maximum comes from the `counter_window_opened` event.

## Verified (run on this machine, earlier stages)

- `python tools/art/validate_art.py` passes on the placeholder art (5 sources, 7 PNGs).
- `python tools/art/build_art.py` and `python tools/art/preview_art.py` run; `art/build/contact_sheet.png` was viewed and renders correctly.
- `python -m unittest discover -s tests` runs 11 tests, all pass, including: bad tile size, off-palette symbol, ragged rows, missing kind, seam mismatch, bad sprite size, partial transparency and off-palette PNG pixels all **fail** validation as intended.

- Godot 4.7.2 (extracted from the zip to `C:\Tools\Godot\`, PATH untouched; the `.exe` named folder in Downloads was empty). `--headless --import --quit` exits 0 with no errors. `tests/smoke_project.gd` prints `SMOKE OK`: it checks the display and filter settings, that `tileset.tres` loads with 16x16 tiles and 4 tiles, and that `sprites.png` and `sprites.json` load.

## Not verified

- (Fixed on the arena branch: the project now has a main scene, so `godot_console --headless --path . --quit-after 120` runs it. On branches without the arena, `--quit` alone still fails with "no main scene defined".)
- Tiles were not rendered in a running Godot window, so seam-free display with camera movement is unchecked.
- Codex: `codex-cli 0.162.1` is installed and logged in (ChatGPT). Its headless flags and model names are recorded in `docs/ROUTING.md`, but **no Codex run has been tested yet**, including whether Codex follows `AGENTS.md` and whether the listed models work with `codex exec -m`.
- Whether the art looks good: the human must judge the contact sheet. The seam check is a heuristic.

## Codex test run (2026-10-15): failed, environment problem

A light-tier task (`gpt-6-luna`, `--sandbox workspace-write`, worktree `..\Adventure_of_Totoy_worktrees\grass-polish`, branch `agent/tile/grass-polish`) changed nothing. Codex could not start any shell: `Failed to create unified exec process: helper_unknown_error: setup refresh had errors`. `codex doctor` shows `sandbox backend: elevated`, `sandbox provisioning: failed`. So the Windows sandbox for Codex is not set up on this machine; the model, login and prompt were not the problem. Not fixed, because re-provisioning is a system-level change and the bypass flags were ruled out. The worktree is clean and still exists (not deleted). Also seen: `failed to refresh available models: request timed out` (network, minor).

**Resolved the same day.** Cause: the Codex *desktop app* was running and held `node_repl.exe` open (Windows error 32 in `~/.codex/.sandbox/sandbox.<date>.log`), so the sandbox setup refresh failed. After fully quitting the desktop app (tray icon too), `codex sandbox cmd /c echo ok` worked and the task ran. **Rule for headless runs and the Stage 2 harness: quit the Codex desktop app first**, or the sandbox may fail again. Re-test run: `gpt-6-luna`, `workspace-write`, branch `agent/tile/grass-polish` (commit `ae1c462`): changed 3 pixels of `grass.txt` (gold flecks), regenerated `art/build/`, stayed in its folders, ran validate/build/preview, did not commit. Claude Code reran validate and tests (pass) and confirmed the rebuild is identical. Not merged; waiting for the human's look at the contact sheet.

## Open questions for the human

1. Add `C:\Tools\Godot` to PATH (as `godot` / `godot_console`)? Not done; the docs use the full path.
2. Art mood: the design says cozy and readable (Stardew-like feeling). Is DB16 acceptable for that, or do you want a warmer custom palette?
3. Is `tools/` and `harness/` being owned by Claude Code acceptable (not in the brief's routing table)?
4. Test framework: plain headless GDScript scripts (recommended, no addon) or GUT / GdUnit4 (compatibility with 4.7.2 not checked)?
5. Headless permission setup for `claude -p` / `codex exec` needs your decision before Stage 2 (planned for Codex: `--sandbox workspace-write` scoped to the task worktree, no bypass flags).
6. Name the game's first-slice ordering: the design says the combat slice (Colossus) comes first; confirm that is the next real work after Stage 1.

## Recommended next steps

1. Human reviews `art/build/contact_sheet.png` and the palette.
2. Codex builds a playable `presentation/` arena for the combat slice (scene, input mapping, drawing telegraphs from the snapshot, HUD, placeholder boss sprite), so the human can playtest and tune `core/tuning.gd`. Needs a boss placeholder sprite and Totoy states in `art/`.
3. Stage 2 (router and worktrees) after Codex is installed.

Verification: `python harness/checks/run_tests.py --worktree .` passed Python tests, Godot import, 55 core tests and every smoke suite. A further windowed six-pattern run passed after gold effect recolouring; screenshots saved under art/build/arena_*.png. No merge performed.

## Black katana form concept (2026-10-17, NOT merged)

Codex generated art/reference/black_katana_form/concept_v1.png with built-in imagegen using Hero_Idle.png as the identity reference. Six poses show activation, empowered body-wrapping black aura, movement and black sword trails. Review-only source, not atlas/runtime art: palette/hard-alpha normalization and aligned animation overlays remain. Concept manifest records provenance and requested buff (right-click black-katana ability, faster attacks and higher damage). No gameplay values were invented or core files edited. Claude needs to expose the weapon ability/buff interface before presentation activation can be wired. Human visual approval pending. No full regression rerun for inactive concept files. Concurrent Claude edits to core/architecture/status were left intact.

## Animated black aura layer study (2026-10-17, NOT merged)

Generated six chronological aura steps, split into back/front rows, at art/reference/black_katana_form/aura_layers_v1.png. A six-frame GIF previews the independently looping aura over the existing walk, dash, attack1 and parry sprites. Preview processing/provenance is in aura_layers_v1.json. This is an inactive reference study, not installed runtime sprites. Front-layer density/occlusion needs human review before import; no claim of final motion quality. Core must expose active weapon-buff state and timing/events before presentation can activate this across all actions. No core or gameplay changes and no full regression rerun for inactive concepts.

## Black katana sword trail concept (2026-10-17, NOT merged)

Added the missing black sword swing effect as sword_trail_v1.png and a six-frame sword_swing_preview.gif over hero attack1 frames under art/reference/black_katana_form. Built-in imagegen supplied the artwork. Source provenance, preview processing and timing notes are in sword_trail_v1.json. Raw source margins need isolation/alignment before runtime import. This is an inactive concept, no game effect or core rules changed, and no full regression rerun. Human motion/art approval and Claude buff-state interface are still required for integration.

## Warden body size proposal 2.5x (2026-10-31, Codex)

Owner requested2.5x current size. art/reference/warden_size_2p5 contains60 nearest-neighbour120x120 bodies (anchor50,110), side-by-side idle/walk and all-body GIFs, comparison PNG and reproducible script. V4 hashes unchanged; source palette/hard alpha preserved. Review only, no runtime/core/range edits. Weapon-attached effects need re-registration before integration; ground hit geometry remains core-owned. Graphify unavailable. Existing dirty files preserved.
