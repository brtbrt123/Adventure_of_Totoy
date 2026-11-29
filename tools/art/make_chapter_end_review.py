"""A sheet and a GIF for the owner from presentation/review/chapter_end/capture_chapter_end.gd (step 4d: the story reaches Rootcrown;
what follows the Colossus's fall). Made for the mock review of 2026-11-29: real game, the chapter-end card a MOCK then (the owner
approved it and it was wired the same day; the capture now records the scene's own card, so rerunning this labels a wired card a mock).

    python tools/art/make_chapter_end_review.py
"""
from __future__ import annotations

import json
import os
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[2]
CAPTURES = Path(os.environ.get("APPDATA", "")) / "Godot" / "app_userdata" / "Adventure of Totoy" / "chapter_end"
OUT = ROOT / "presentation" / "review" / "chapter_end"
TICK_MS = 1000.0 / 60.0
GIF_SCALE = 2  # the 384x216 view drawn 2x (the capture is 3x)
STILLS = [
    ("ce_01_fall", "1. The last blow: the Colossus breaks apart (real game)"),
    ("ce_02_guardian_falls", "2. THE GUARDIAN FALLS (the toast the game already shows)"),
    ("ce_03_beacon_lit", "3. The beacon is lit; Totoy walks up the hill"),
    ("ce_04_card", "4. PROPOSED card fades in (MOCK, not wired): KEEP EXPLORING marked"),
    ("ce_05_card_title", "5. PROPOSED card (MOCK): RETURN TO TITLE marked"),
]


def font(size: int) -> ImageFont.FreeTypeFont | ImageFont.ImageFont:
    for name in ("segoeui.ttf", "arial.ttf"):
        try:
            return ImageFont.truetype(name, size)
        except OSError:
            continue
    return ImageFont.load_default()


def label(image: Image.Image, text: str, size: int = 15) -> Image.Image:
    strip = size + 10
    out = Image.new("RGB", (image.width, image.height + strip), (12, 12, 16))
    out.paste(image, (0, 0))
    ImageDraw.Draw(out).text((8, image.height + 3), text, fill=(240, 236, 214), font=font(size))
    return out


def main() -> int:
    meta_path = CAPTURES / "meta.json"
    if not meta_path.exists():
        print("no capture: run presentation/review/chapter_end/capture_chapter_end.gd windowed first")
        return 1
    meta = json.loads(meta_path.read_text(encoding="utf-8"))
    OUT.mkdir(parents=True, exist_ok=True)
    tiles = []
    for name, title in STILLS:
        path = CAPTURES / f"{name}.png"
        if not path.exists():
            print(f"{name}: missing")
            continue
        image = Image.open(path).convert("RGB")
        image.save(OUT / f"{name}.png")
        tiles.append(label(image.resize((image.width // 3 * 2, image.height // 3 * 2), Image.Resampling.NEAREST), title))
    if tiles:
        w, h = tiles[0].size
        sheet = Image.new("RGB", (w * 2, h * ((len(tiles) + 1) // 2) + 34), (12, 12, 16))
        ImageDraw.Draw(sheet).text((8, 6), "Step 4d: after the Colossus falls in Rootcrown (REAL game; the chapter-end card is a MOCK, not wired)",
                                   fill=(240, 236, 214), font=font(18))
        for i, tile in enumerate(tiles):
            sheet.paste(tile, ((i % 2) * w, 34 + (i // 2) * h))
        sheet.save(OUT / "chapter_end_sheet.png")
        print("chapter_end_sheet.png", sheet.size)
    frames: list[Image.Image] = []
    card_from = int(meta["card_picture"])
    for i in range(int(meta["pictures"])):
        path = CAPTURES / "seq" / f"seq_{i:04d}.png"
        if not path.exists():
            continue
        view = Image.open(path).convert("RGB")
        view = view.resize((view.width // 3 * GIF_SCALE, view.height // 3 * GIF_SCALE), Image.Resampling.NEAREST)
        words = "REAL game; the chapter-end card is a MOCK (proposed, not wired)" if i >= card_from else "REAL game: the last blow and the fall"
        frames.append(label(view, words, 13).quantize(colors=160, method=Image.Quantize.MEDIANCUT))
    if frames:
        duration = max(20, round(int(meta["every"]) * TICK_MS / 10.0) * 10)
        durations = [duration] * len(frames)
        durations[-1] = 1500
        target = OUT / "chapter_end.gif"
        frames[0].save(target, save_all=True, append_images=frames[1:], duration=durations, loop=0)
        print(f"{target.name}: {len(frames)} frames, {sum(durations) / 1000:.1f} s, {target.stat().st_size / 1e6:.1f} MB")
    return 0


if __name__ == "__main__":
    sys.exit(main())
