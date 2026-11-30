"""Stage Adventure of Totoy's assets for the private Google Drive backup (docs/ASSET_BACKUP.md).

The Drive copy is uploaded by Claude through the Google Drive connector, one file per call,
with a limit of about 7 MB per file (a 10,000,000-byte request, base64-encoded). This script does everything before the upload, read-only on the
project:

- sorts every file of the asset areas into a Drive folder by kind, or leaves it out with a reason
  (Godot .import/.uid metadata, logs, code, gitignored art/build scratch output);
- packs the bulk sets into deterministic zips in the stage folder (art/src text grids, art/build
  frame PNGs, the old arena screenshots, one zip per art/reference subfolder, split into parts
  under 9.5 MB);
- writes uploads.json: one entry per Drive file (Drive folder, title, mime type, local path,
  sha256, size, the repo paths it holds), plus the files too large for the connector;
- `diff` compares uploads.json with uploaded.json (the record of the last upload) and lists
  what is new, changed or gone, so an update only re-uploads those.

Usage (from the project root):
    python tools/backup/drive_assets.py stage --stage <folder>   # build zips and uploads.json
    python tools/backup/drive_assets.py diff --stage <folder>    # what changed since the last upload

The connector only sends files from folders the Claude session may read (the project and the
session's scratchpad), so pass a scratchpad folder as --stage when Claude will upload; the
default %LOCALAPPDATA%/TotoyDriveBackup is refused by it. The record of the last upload is
%LOCALAPPDATA%/TotoyDriveBackup/uploaded.json (--record to use another copy; a copy and the
Drive folder IDs, drive_folders.json, are also in Drive's "_backup record" folder). After an
upload, copy the new uploads.json over uploaded.json in both places. Zips are deterministic:
the same content gives the same sha256, so unchanged parts are not re-uploaded.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import subprocess
import sys
import zipfile
import zlib
from collections import defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
TOP = "Adventure of Totoy - assets"
LIMIT = 7_350_000  # bytes per Drive file; the connector refuses a request over 10,000,000 bytes,
                   # and the file travels base64-encoded (4/3 larger), so about 7.4 MB is the real cap

AREAS = ["art/src", "art/build", "art/reference", "art/ui_kit", "art/palette.json",
         "presentation/village", "presentation/forest", "presentation/audio",
         "presentation/fonts", "presentation/review"]

F_SPRITES = f"{TOP}/1 Sprites and tiles"
F_REF = f"{TOP}/2 References and generator originals"
F_UI = f"{TOP}/3 UI"
F_MAPS = f"{TOP}/4 Maps"
F_AUDIO = f"{TOP}/5 Audio"
F_FONTS = f"{TOP}/6 Fonts"
F_REVIEW = f"{TOP}/7 Review pictures and GIFs"

CODE_EXT = {".py", ".gd", ".pyc"}
ATLAS = {"sprites.png", "sprites_white.png", "sprites_gold.png", "sprites_dark.png", "sprites.json",
         "tiles.png", "tiles.json", "tileset.tres"}
MIME = {".png": "image/png", ".gif": "image/gif", ".jpg": "image/jpeg", ".jpeg": "image/jpeg",
        ".webp": "image/webp", ".json": "application/json", ".txt": "text/plain",
        ".md": "text/markdown", ".wav": "audio/wav", ".ogg": "audio/ogg", ".mp3": "audio/mpeg",
        ".ttf": "font/ttf", ".otf": "font/otf", ".zip": "application/zip", ".tres": "text/plain",
        ".fnt": "text/plain", ".csv": "text/csv", ".svg": "image/svg+xml"}
FIXED_TIME = (1980, 1, 1, 0, 0, 0)  # zip entry time, so a zip's hash changes only with its content


def git_set(args: list[str]) -> set[str]:
    out = subprocess.run(["git", "-C", ROOT] + args, capture_output=True, text=True, encoding="utf-8")
    return {line for line in out.stdout.split("\0") if line}


def walk(path: str):
    full = os.path.join(ROOT, path)
    if os.path.isfile(full):
        yield path
        return
    for dp, dn, fn in os.walk(full):
        dn.sort()
        for f in sorted(fn):
            yield os.path.relpath(os.path.join(dp, f), ROOT).replace("\\", "/")


def classify(rel: str, ignored: set[str]) -> tuple[str | None, str | None, str | None]:
    """Return (drive_path, zip_group, None) or (None, None, exclusion_reason).

    drive_path is the Drive folder plus title for a loose file; zip_group names the zip a file
    is packed into (its Drive folder plus the zip's base name, before any part split).
    """
    name = rel.rsplit("/", 1)[-1]
    low = name.lower()
    ext = os.path.splitext(low)[1]
    if low.endswith((".import", ".uid")) or ".tmp" in low or low.endswith("~"):
        return None, None, "Godot/editor metadata (.import, .uid, temp files): Godot regenerates them"
    if ext == ".log" or low.endswith("_log.txt"):
        return None, None, "tool and import logs: not assets"
    if ext in CODE_EXT:
        return None, None, "code (.py, .gd): lives in git, not an asset"
    if low == ".gitkeep" or low == ".gdignore":
        return None, None, "folder markers (.gitkeep, .gdignore)"
    if rel.startswith("art/src/"):
        return None, f"{F_SPRITES}/art_src_sprite_grids", None
    if rel == "art/palette.json":
        return f"{F_SPRITES}/palette.json", None, None
    if rel.startswith("art/build/"):
        sub = rel[len("art/build/"):]
        if rel in ignored:
            return None, None, "art/build scratch output that git ignores (motion frames, weapon contact pages): regenerable"
        if sub.startswith(("sprites/", "tiles/")):
            return None, f"{F_SPRITES}/art_build_frames", None
        if "/" not in sub and (sub in ATLAS or sub.endswith("_manifest.json")):
            return f"{F_SPRITES}/Atlases/{sub}", None, None
        if "/" not in sub and sub.startswith("contact_sheet") and sub.endswith(".png"):
            return f"{F_SPRITES}/Contact sheets/{sub}", None, None
        if "/" not in sub and sub.startswith("arena_"):
            return None, f"{F_REVIEW}/art_build_arena_screenshots", None
        return f"{F_SPRITES}/Other build files/{sub}", None, None
    if rel.startswith("art/reference/"):
        sub = rel[len("art/reference/"):]
        if "/" in sub:
            return None, f"{F_REF}/{sub.split('/')[0]}", None
        return f"{F_REF}/{sub}", None, None
    if rel.startswith("art/ui_kit/"):
        return f"{F_UI}/art ui_kit/{rel[len('art/ui_kit/'):]}", None, None
    if rel.startswith(("presentation/village/", "presentation/forest/")):
        return f"{F_MAPS}/{rel.split('/', 1)[1]}", None, None
    if rel.startswith("presentation/audio/"):
        return f"{F_AUDIO}/{rel[len('presentation/audio/'):]}", None, None
    if rel.startswith("presentation/fonts/"):
        return f"{F_FONTS}/{rel[len('presentation/fonts/'):]}", None, None
    if rel.startswith("presentation/review/"):
        return f"{F_REVIEW}/{rel[len('presentation/review/'):]}", None, None
    return None, None, "outside the asset areas"


def sha256(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def zip_root(group: str) -> str:
    """The folder a zip group's entries are stored relative to."""
    base = group.rsplit("/", 1)[-1]
    if base == "art_src_sprite_grids":
        return "art/src"
    if base == "art_build_frames":
        return "art/build"
    if base == "art_build_arena_screenshots":
        return "art/build"
    return "art/reference"


def write_zip(path: str, members: list[str], root: str) -> None:
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED, compresslevel=6) as z:
        for rel in members:
            info = zipfile.ZipInfo(os.path.relpath(rel, root).replace("\\", "/"), FIXED_TIME)
            info.compress_type = zipfile.ZIP_DEFLATED
            info.external_attr = 0o644 << 16
            with open(os.path.join(ROOT, rel), "rb") as f:
                z.writestr(info, f.read(), compresslevel=6)


def pack_parts(members: list[str]) -> tuple[list[list[str]], list[str]]:
    """Split members (in path order) into parts whose compressed size stays under LIMIT.

    Returns (parts, too_large) where too_large are single files that cannot fit any part.
    """
    parts: list[list[str]] = [[]]
    budget = 0
    too_large: list[str] = []
    for rel in members:
        data = open(os.path.join(ROOT, rel), "rb").read()
        cost = len(zlib.compress(data, 6)) + 2 * len(rel) + 200
        if cost > LIMIT:
            too_large.append(rel)
            continue
        if budget + cost > LIMIT and parts[-1]:
            parts.append([])
            budget = 0
        parts[-1].append(rel)
        budget += cost
    return [p for p in parts if p], too_large


def stage(stage_dir: str) -> None:
    tracked = git_set(["ls-files", "-z"])
    ignored = git_set(["ls-files", "-z", "--others", "--ignored", "--exclude-standard"])
    zips_dir = os.path.join(stage_dir, "zips")
    os.makedirs(zips_dir, exist_ok=True)

    loose: list[dict] = []
    groups: dict[str, list[str]] = defaultdict(list)
    excluded: dict[str, list] = defaultdict(lambda: [0, 0])
    git_state: dict[str, str] = {}
    for area in AREAS:
        for rel in walk(area):
            git_state[rel] = "tracked" if rel in tracked else ("ignored" if rel in ignored else "untracked")
            drive_path, group, reason = classify(rel, ignored)
            size = os.path.getsize(os.path.join(ROOT, rel))
            if reason:
                excluded[reason][0] += 1
                excluded[reason][1] += size
            elif group:
                groups[group].append(rel)
            else:
                loose.append({"drive": drive_path, "src": rel, "size": size})

    items: list[dict] = []
    too_large: list[dict] = []
    for rec in loose:
        if rec["size"] > LIMIT:
            too_large.append({"src": rec["src"], "size": rec["size"], "drive_folder": os.path.dirname(rec["drive"]),
                              "git": git_state[rec["src"]]})
            continue
        path = os.path.join(ROOT, rec["src"]).replace("\\", "/")
        ext = os.path.splitext(rec["src"])[1].lower()
        items.append({"drive_folder": os.path.dirname(rec["drive"]), "title": os.path.basename(rec["drive"]),
                      "mime": MIME.get(ext, "application/octet-stream"), "local": path,
                      "sha256": sha256(path), "size": rec["size"], "holds": [rec["src"]],
                      "git": git_state[rec["src"]]})

    written = set()
    for group in sorted(groups):
        members = sorted(groups[group])
        parts, big = pack_parts(members)
        for rel in big:
            too_large.append({"src": rel, "size": os.path.getsize(os.path.join(ROOT, rel)),
                              "drive_folder": os.path.dirname(group), "git": git_state[rel]})
        base = group.rsplit("/", 1)[-1]
        for i, part in enumerate(parts, 1):
            title = f"{base}.zip" if len(parts) == 1 else f"{base}.part{i}of{len(parts)}.zip"
            path = os.path.join(zips_dir, title)
            write_zip(path, part, zip_root(group))
            size = os.path.getsize(path)
            if size > 7_400_000:
                sys.exit(f"FAIL: {title} is {size} bytes, over the connector limit; lower LIMIT")
            written.add(title)
            items.append({"drive_folder": os.path.dirname(group), "title": title, "mime": "application/zip",
                          "local": path.replace("\\", "/"), "sha256": sha256(path), "size": size,
                          "holds": part, "git": "zip"})
    for name in os.listdir(zips_dir):  # drop zips left over from an earlier stage run
        if name not in written:
            os.remove(os.path.join(zips_dir, name))

    items.sort(key=lambda r: (r["drive_folder"], r["title"]))
    folders = sorted({r["drive_folder"] for r in items} | {r["drive_folder"] for r in too_large})
    all_folders = set()
    for f in folders:
        parts = f.split("/")
        for i in range(1, len(parts) + 1):
            all_folders.add("/".join(parts[:i]))
    out = {"top": TOP, "folders": sorted(all_folders, key=lambda f: (f.count("/"), f)), "items": items,
           "too_large": sorted(too_large, key=lambda r: -r["size"]),
           "excluded": {k: {"files": v[0], "bytes": v[1]} for k, v in excluded.items()}}
    with open(os.path.join(stage_dir, "uploads.json"), "w", encoding="utf-8") as f:
        json.dump(out, f, indent=1)

    held = sum(len(r["holds"]) for r in items)
    print(f"Drive files {len(items)} (holding {held} repo files), {sum(r['size'] for r in items) / 1048576:.1f} MB,"
          f" folders {len(out['folders'])}")
    print(f"too large for the connector: {len(too_large)} files,"
          f" {sum(r['size'] for r in too_large) / 1048576:.1f} MB")
    for r in out["too_large"]:
        print(f"   {r['size'] / 1048576:5.1f} MB {r['git']:9s} {r['src']}")
    for k, v in sorted(excluded.items(), key=lambda kv: -kv[1][1]):
        print(f"left out: {v[0]:5d} files {v[1] / 1048576:6.1f} MB  {k}")
    print("uploads.json:", os.path.join(stage_dir, "uploads.json"))


def diff(stage_dir: str, rec_path: str) -> None:
    now = json.load(open(os.path.join(stage_dir, "uploads.json"), encoding="utf-8"))
    if not os.path.exists(rec_path):
        sys.exit(f"no record at {rec_path}: download uploaded.json from Drive's '_backup record' folder"
                 " and pass it with --record")
    old = json.load(open(rec_path, encoding="utf-8"))
    key = lambda r: f"{r['drive_folder']}/{r['title']}"
    a = {key(r): r["sha256"] for r in old["items"]}
    b = {key(r): r["sha256"] for r in now["items"]}
    new = sorted(k for k in b if k not in a)
    changed = sorted(k for k in b if k in a and a[k] != b[k])
    gone = sorted(k for k in a if k not in b)
    for label, rows in (("NEW", new), ("CHANGED", changed), ("GONE", gone)):
        print(f"{label}: {len(rows)}")
        for k in rows:
            print("   ", k)


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("command", choices=["stage", "diff"])
    home = os.path.join(os.environ.get("LOCALAPPDATA", ROOT), "TotoyDriveBackup")
    ap.add_argument("--stage", default=home,
                    help="where zips and uploads.json go; must be a folder the uploading session may send from")
    ap.add_argument("--record", default=os.path.join(home, "uploaded.json"),
                    help="the record of the last upload (uploaded.json)")
    args = ap.parse_args()
    os.makedirs(args.stage, exist_ok=True)
    stage(args.stage) if args.command == "stage" else diff(args.stage, args.record)


if __name__ == "__main__":
    main()
