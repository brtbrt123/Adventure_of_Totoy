"""GIFs and a sheet for the owner from presentation/review/hit_feedback/capture_kills.gd (part 3 of docs/PLAN_hit_feedback.md: kills
that react to the killing blow). Each kill is shown zoomed (half the 384x216 view round it, drawn 4x) from just before the blow until
its pieces are gone, then the first kill again slowed down 3 times. One GIF per version: slice (the katana's own), slice with
hit-stop, the Star Staff's own (stars), ash and shatter (forced on the same fight to show those looks). Real game; the reactions are a MOCK, not wired yet.

    python tools/art/make_kill_gif.py
"""
from __future__ import annotations

import json
import os
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[2]
CAPTURES = Path(os.environ.get("APPDATA", "")) / "Godot" / "app_userdata" / "Adventure of Totoy" / "hit_feedback"
OUT = ROOT / "presentation" / "review" / "hit_feedback"
TICK_MS = 1000.0 / 60.0
ZOOM = 4
HALF = (96, 54)  # half the crop, in view pixels (the crop is half the view)
BEFORE, AFTER = 6, 34  # pictures round each kill
VERSIONS = [
    ("kills_slice", "SLICE: the katana's kills (a blade cuts them in two)"),
    ("kills_slice_hitstop", "SLICE with HIT-STOP: the game holds 4 frames on each kill"),
    ("kills_staff", "STARS: the Star Staff's kills (its blows and Disintegration burst into starlight)"),
    ("kills_ash", "ASH: how a lightning or Spirit Lantern kill looks (forced here)"),
    ("kills_shatter", "SHATTER: how a blunt kill (the Stone Ward) looks (forced here)"),
]


def font(size: int) -> ImageFont.FreeTypeFont | ImageFont.ImageFont:
    for name in ("segoeui.ttf", "arial.ttf"):
        try:
            return ImageFont.truetype(name, size)
        except OSError:
            continue
    return ImageFont.load_default()


def crop(folder: Path, picture: int, x: float, y: float) -> Image.Image | None:
    path = folder / ("seq_%04d.png" % picture)
    if not path.exists():
        return None
    view = Image.open(path).convert("RGB")
    view = view.resize((view.width // 3, view.height // 3), Image.Resampling.NEAREST)
    cx = min(max(int(x), HALF[0]), view.width - HALF[0])
    cy = min(max(int(y) - 18, HALF[1]), view.height - HALF[1])
    box = (cx - HALF[0], cy - HALF[1], cx + HALF[0], cy + HALF[1])
    return view.crop(box).resize((HALF[0] * 2 * ZOOM, HALF[1] * 2 * ZOOM), Image.Resampling.NEAREST)


def label(image: Image.Image, text: str) -> Image.Image:
    d = ImageDraw.Draw(image)
    d.rectangle((0, image.height - 24, image.width, image.height), fill=(12, 12, 16))
    d.text((8, image.height - 22), text, fill=(240, 236, 214), font=font(15))
    return image


def kills_of(meta: dict) -> list[dict]:
    seen: list[dict] = []
    for k in meta["kills"]:
        if all(abs(k["picture"] - s["picture"]) > 4 for s in seen):
            seen.append(k)
    return seen


def main() -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    sheet_rows = []
    for name, title in VERSIONS:
        folder = CAPTURES / name
        if not (folder / "meta.json").exists():
            print(f"{name}: no capture")
            continue
        meta = json.loads((folder / "meta.json").read_text(encoding="utf-8"))
        frames: list[tuple[Image.Image, int]] = []
        kills = kills_of(meta)
        for k in kills:
            for p in range(k["picture"] - BEFORE, k["picture"] + AFTER):
                image = crop(folder, p, k["x"], k["y"])
                if image is not None:
                    frames.append((label(image, title + "   (REAL game; reaction MOCK)"), 2))
        if kills:
            first = kills[0]
            for p in range(first["picture"] - 2, first["picture"] + 24):
                image = crop(folder, p, first["x"], first["y"])
                if image is not None:
                    frames.append((label(image, title + "   slowed x3"), 6))
            sheet_rows.append((title, [crop(folder, first["picture"] + d, first["x"], first["y"]) for d in (0, 2, 4, 8, 14, 22)]))
        images = [f[0].quantize(colors=128, method=Image.Quantize.MEDIANCUT) for f in frames]
        durations = [max(20, round(f[1] * TICK_MS / 10.0) * 10) for f in frames]
        target = OUT / f"{name}.gif"
        images[0].save(target, save_all=True, append_images=images[1:], duration=durations, loop=0)
        print(f"{target.name}: {len(images)} frames, {sum(durations) / 1000:.1f} s, {target.stat().st_size / 1e6:.1f} MB, {len(kills)} kills")
    if sheet_rows:
        w, h = HALF[0] * 2 * 2, HALF[1] * 2 * 2
        sheet = Image.new("RGB", (w * 6, (h + 26) * len(sheet_rows) + 34), (12, 12, 16))
        d = ImageDraw.Draw(sheet)
        d.text((8, 6), "Kills that react to the killing blow: the first kill of each version, from the blow on (REAL game; reactions MOCK, not wired)",
               fill=(240, 236, 214), font=font(18))
        for r, (title, tiles) in enumerate(sheet_rows):
            y0 = 34 + r * (h + 26)
            d.text((8, y0 + 3), title, fill=(190, 186, 170), font=font(15))
            for c, tile in enumerate(tiles):
                if tile is not None:
                    sheet.paste(tile.resize((w, h), Image.Resampling.NEAREST), (c * w, y0 + 24))
        sheet.save(OUT / "kills_sheet.png")
        print("kills_sheet.png", sheet.size)
    return 0


if __name__ == "__main__":
    sys.exit(main())
