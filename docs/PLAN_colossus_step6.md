# Step 6 plan: the story moments around the Colossus

Status: **approved 2026-11-30** (the owner: "Yes, build 6a", with the recommended choices below). Step 6 of [[FINAL_SCENE_chapter1]].
The owner writes the lines; Claude drafts placeholders in `data/dialogue/`. The victory cutscene is built last (6e). Every new look
is shown as a picture before it is wired.

## The owner's choices (the recommended ones)

| # | Question | Choice |
|---|---|---|
| 1 | Totoy | Silent; narration speaks for the road |
| 2 | Repeats | Story lines once per save; the boss name card on every wake |
| 3 | Getting home | A fade to the village after the fragment |
| 4 | Reward | Stone Ward |
| 5 | Credits | A later step (the audio licence questions are open) |

## Parts

| Part | What the player gets | New work |
|---|---|---|
| **6a** Climb, entrance, phases | A caption on entering Rootcrown and on the landing, the boss name card as it wakes, a caption at each phase change and at the fall. Captions never pause the game or cover warnings. | `core/story_book.gd`, `data/dialogue/chapter1_story.json`, story triggers in `core/explore_core.gd` (event `story_moment`, snapshot `story_caption` / `story_card`), a caption strip and a name card in presentation |
| **6b** The fragment | After the fall, [E] LOOK at a glowing stone in the rubble: Stone Ward | a "look" object in core, a small picture of the stone |
| **6c** Home | A caption on reaching the village, Edda binds the fragment, Mira marks the Tides region; the chapter-end card moves to after Mira | village dialogue, the line budget raised from 60 to 100 |
| **6d** Second memory | Two silent pictures: Totoy running downhill with the key | two pictures (the owner's, or Higgsfield after an OK on credits) |
| **6e** Victory cutscene (last) | The storyboard's four beats: last blow, it breaks apart, the song goes home, the beacon lights | cutscene playback on the road; the beacon lights on a new flag the cutscene sets |

Each part: core tests, a headless smoke, the full test run, real captures.

## 6a as built (2026-11-30: built and wired on the owner's "Yes, wire them")

- **Data** `data/dialogue/chapter1_story.json`: `moments {id: {scene, on {event, ...}, kind (caption or card), once, hold, title, lines}}`.
  Triggers: `scene_entered`, `checkpoint` (checkpoint id), `encounter_started` and `encounter_cleared` (encounter id), `boss_phase` (phase).
  A `once` moment sets the story flag `story_<id>` when it shows (saved; never again). The name card is not `once`: it shows on every wake.
- **Core** `core/story_book.gd` (load, match, validate) and `ExploreCore`: after each step the step's events are matched; a moment
  emits `story_moment` and goes into the snapshot (`story_caption` for captions, queued one after another; `story_card` for the
  name card), each with its start and end tick. Presentation only draws them.
- **Presentation**: `presentation/ui/story_overlay.tscn` (a caption strip near the top, the name card across the middle), added to the
  HUD by `explore_scene.gd` and fed from the snapshot; hidden under the menu, a conversation and the chapter-end card.
- **The fall** waits 70 ticks (`delay`) for the LEVEL UP banner; the chapter-end card now comes 240 ticks after the fall (was 160).
- **Debug key Y** also clears Rootcrown's `story_*` flags so the moments play again.

The draft lines are in the data file; the owner rewrites them.

Pictures: `presentation/review/story_6a/story_6a_sheet.png` (the wired game) and `story_6a_mock_sheet.png` (the approved mock).
Tests: `tests/core/test_story.gd`, `tests/smoke_story.gd`. Next: the owner rewrites the lines and playtests; then 6b.
