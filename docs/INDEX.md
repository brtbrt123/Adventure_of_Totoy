# Adventure of Totoy: vault index

Open the `docs/` folder as a vault in Obsidian. Start here; every note links onward. A new Claude session reads [[HANDOFF]] first.

## Start here
- [[HANDOFF]]: where we are, what is next, how the human works
- [[STATUS]]: the detailed log, newest first (trust `git log` over "NOT committed" labels)
- [[CHAPTER1_PLAN]]: what chapter 1 is and the six build steps

## The game and the rules
- [[GAME_DESIGN]]: the human's design (do not rewrite)
- [[architecture]]: the core/presentation interface, including "Layered scenes"
- [[HARNESS]]: the checks (the full test run, the art checks) and which to run for which change
- Decisions: [[0001-stage1-setup-choices]], [[0002-totoy36-palette]], [[0003-core-test-runner-and-preload]], [[0004-sharp-ui-text]], [[0005-384x216-fantasy-ui]]
- The working rules live in `CLAUDE.md` at the project root (not in the vault)

## Shared presentation
- [[ANIMATION_EDITING]]: edit every character animation in Godot (SpriteFrames in presentation/animations), repaint frames (art/overrides), the animation galleries
- [[WEAPON_PATHS]]: the blades' basic slash, drawn from the swing's hit area (reach and arc) and turned with the hero
- [[MOBILE_BLUEPRINT]]: proposal for a phone version (touch layout, HUD moved up, screen sizes, open questions)
- [[TAB_MENU]]: the TAB menu (HERO, GEAR, QUESTS): layout, scenes, controller, generator, rules, tests
- [[EFFECTS_REDO]]: the staff-style effects redo: every layer and its file, the generators, the captures, the image-generator accounts
- Project skills (`.claude/skills/`): totoy-art-pipeline, totoy-review-capture, totoy-session-close: the exact steps for art, captures and closing a session

## Work in progress
- [[CLAUDE_TASK_village_playtest_polish]]: roomier training yard, Tovan first sword/unarmed state and reward event (done; kept as the record)
- [[CLAUDE_TASK_explore_hud_values]]: open: Edge and Aspect timers in the road snapshot for the road HUD
- [[WARDEN_INTEGRATION]]: the Runebound Warden: look rules, the core interface presentation reads, effects, sounds and how the art got here
- [[GODOT_EDITABLE_PLAN]]: making props, maps, animations and effects editable in Godot; phase 1 renderer wiring still to do
- [[PLAN_hollow_trial]], [[PROGRESSION_PLAN]]: the Hollow Trial and the village progression plans
- [[LAYERED_SCENE_PILOT]]: floor painting plus separate props; prompts for the images
- [[LAYERED_VILLAGE_FOREST]]: redoing the village and forest as layered scenes (prompts, steps)
- [[FINAL_SCENE_chapter1]]: the chapter's final scene and boss (plan v2 with the owner's decisions): Rootcrown v2 (debug key Y, 2026-11-26) is built from the other forest scenes' own art at about the old arena's size, after the first build was rejected; next the redesigned Colossus
- [[PLAN_colossus_step3]]: step 3, the redesigned Colossus in the road engine: the owner's decisions, numbers, build order, the victory cutscene proposal; parts 3a (2026-11-27), 3b and 3c (2026-11-28) built, so step 3 is complete: ten attacks, three phases, the Briar Ring, the PixelFX effects (captures in `presentation/review/colossus_3a/`, `colossus_3b/`, `colossus_3c/`)
- [[PLAN_colossus_step4]]: step 4, the Colossus's real body rigged from the approved concept (`tools/art/rig_colossus.py`) and its appearing animation; 4a previews in `presentation/review/colossus_4a/`, 4b sheets and GIFs in `colossus_4b/`, 4c real captures in `colossus_4c/` (wired 2026-11-28); 4d (2026-11-29): the glade's arch leads to Rootcrown, and the chapter-end card is wired (pictures in `presentation/review/chapter_end/`)
- [[PLAN_colossus_step5]]: step 5, effects for the Colossus's six attacks kept from the arena (PixelFX ground-slam, stone shards, pale dust); proposals, GIFs and the wired comparison in `presentation/review/colossus_5/`; all six wired 2026-11-28
- [[PLAN_hit_feedback]]: hit feedback from the owner's TikTok reference: damage numbers, hit counter, the redesigned mob bar and level badge (wired 2026-11-28), and kills that react to the killing blow (slice, ash, stars, shatter; wired 2026-11-29)
- [[PLAN_colossus_step6]]: step 6, the story moments around the Colossus (6a-6e, the victory cutscene last); 6a's triggers in core (`core/story_book.gd`, `data/dialogue/chapter1_story.json`), its caption and name card wired (pictures in `presentation/review/story_6a/`)
- [[STORY_ROAD_chapter1]]: draft story for the road from Lanternfen to the Stag Glade (follow the blue light); to be revised after the final-scene plan

## Art references
- [[ART_PROMPTS_GEMINI]], [[GEMINI_PROMPT_PACK]]
- [[ASSET_BACKUP]]: every asset backed up, organized, on the owner's private Google Drive (2026-11-29), what is still missing and how to update it (`tools/backup/drive_assets.py`)
- Review images are in `previews/`
- The chapter 1 lines before and after the 2026-11-30 rewrite: `presentation/review/chapter1_lines/before_after.md`

## Keeping this useful
- When you finish a piece of work, update [[STATUS]] and [[HANDOFF]], and add the new note here.
- Plain markdown only. Do not commit `.obsidian/` (it is ignored).
