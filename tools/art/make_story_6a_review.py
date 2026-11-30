"""The review sheet for step 6a (docs/PLAN_colossus_step6.md) from presentation/review/story_6a/capture_story_6a.gd: the real game in
Rootcrown with the story moments the core plays, drawn by presentation/ui/story_overlay.tscn: a mock the capture added for the
review (story_6a_mock_sheet.png), wired into the game on the owner's "Yes, wire them" (2026-11-30); the sheet now shows the wired game.

    python tools/art/make_story_6a_review.py
"""
from __future__ import annotations

import os
import shutil
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[2]
CAPTURES = Path(os.environ.get("APPDATA", "")) / "Godot" / "app_userdata" / "Adventure of Totoy" / "story_6a"
OUT = ROOT / "presentation" / "review" / "story_6a"
STILLS = [
    ("s6a_01_climb", "1. Entering Rootcrown: the climb caption"),
    ("s6a_02_landing", "2. The landing checkpoint: its caption waits for the first"),
    ("s6a_03_name_card", "3. The Colossus wakes: the name card, every wake"),
    ("s6a_04_name_card_fading", "4. The card fades as it finishes rising"),
    ("s6a_05_phase2", "5. Phase 2: caption beside the real Briar Ring warning"),
    ("s6a_06_phase3", "6. Phase 3 caption"),
    ("s6a_07_fall", "7. The fall: caption after the LEVEL UP banner"),
]


def font(size: int) -> ImageFont.FreeTypeFont | ImageFont.ImageFont:
    for name in ("segoeui.ttf", "arial.ttf"):
        try:
            return ImageFont.truetype(name, size)
        except OSError:
            continue
    return ImageFont.load_default()


def label(image: Image.Image, text: str, size: int = 16) -> Image.Image:
    strip = size + 12
    out = Image.new("RGB", (image.width, image.height + strip), (12, 12, 16))
    out.paste(image, (0, 0))
    ImageDraw.Draw(out).text((8, image.height + 4), text, fill=(240, 236, 214), font=font(size))
    return out


def main() -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    tiles = []
    for name, title in STILLS:
        path = CAPTURES / f"{name}.png"
        if not path.exists():
            print(f"{name}: missing; run the capture windowed first")
            return 1
        shutil.copyfile(path, OUT / f"{name}.png")
        tiles.append(label(Image.open(path).convert("RGB"), title))
    cols = 2
    w, h = tiles[0].size
    rows = (len(tiles) + cols - 1) // cols
    head = 40
    sheet = Image.new("RGB", (w * cols, h * rows + head), (12, 12, 16))
    ImageDraw.Draw(sheet).text((10, 8), "Step 6a: story moments in Rootcrown. Real game, wired (2026-11-30).",
                               fill=(240, 236, 214), font=font(20))
    for i, tile in enumerate(tiles):
        sheet.paste(tile, ((i % cols) * w, head + (i // cols) * h))
    sheet.save(OUT / "story_6a_sheet.png")
    print("wrote", OUT / "story_6a_sheet.png")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
