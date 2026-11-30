# Asset backup on Google Drive

Made 2026-11-29 on the owner's request (route B: the Claude Google Drive connector, no Drive for desktop). Private: only the owner has access (checked: no shared files under the folder).

- Drive folder: **Adventure of Totoy - assets** (My Drive). Index: the Google Doc **README - asset index** inside it (folders, repo paths, licences and credits, what is missing, how to update).
- Uploaded: 723 Drive files (105 zips, the rest loose) holding 14,842 project files, 622.5 MB; 59 of them (16.5 MB) are not in git.
- Folders: 1 Sprites and tiles (palette, atlases, 27 contact sheets, art_src_sprite_grids.zip, art_build_frames.zip), 2 References and generator originals (72 loose files, one zip or zip parts per art/reference subfolder), 3 UI, 4 Maps (ground paintings), 5 Audio, 6 Fonts, 7 Review pictures and GIFs (+ art_build_arena_screenshots.zip), _backup record.
- Left out on purpose: Godot .import/.uid/temp files, tool logs, code (.py/.gd), gitignored art/build scratch output, `.gitkeep`; never: `data/audio_candidates/`, `.godot/`, the owner's save, secrets.
- **Not uploaded yet: 20 files over the connector's limit (about 7.3 MB per file: a 10,000,000-byte request, base64-encoded), 205 MB.** 13 of them are review GIFs that are not in git (hit_feedback, colossus_5, colossus_sweep, chapter_end): Drive or this PC is their only copy. They need the owner to drag them into the matching Drive folder, Google Drive for desktop, or a byte-split upload. The list is in the index and in `uploads.json` (`too_large`).

## How to update

1. `python tools/backup/drive_assets.py stage --stage <a folder the Claude session may send from, e.g. its scratchpad>` (the connector refuses `%LOCALAPPDATA%`).
2. `python tools/backup/drive_assets.py diff --stage <same folder>` compares with the record `%LOCALAPPDATA%\TotoyDriveBackup\uploaded.json` (copy also in Drive `_backup record/`, with `drive_folders.json`: the folder IDs).
3. Upload NEW and CHANGED entries with the connector (`create_file`, `base64Content` = `sha256:<hash>:<path>`, `disableConversionToGoogleType`); trash the old Drive copy of a changed file and GONE files (owner's OK first).
4. Copy the new `uploads.json` over `uploaded.json` locally and in `_backup record`.

Zips are deterministic (fixed entry times), so unchanged folders give the same hash. Two superseded zip parts from a first, too-large split were moved to the Drive trash during the upload.
