"""The RareFinder icon: a beast's paw print, its claws lit.

Run from the addon folder: python -B .dev/make_icon.py media/RareFinder-Icon.tga [preview folder]
(Pillow). It writes a 64x64 32-bit TGA, as the 1.12 client reads; with a
preview folder, two enlarged PNGs to look at. The look is the family's
(ActionBars' first): a dark round backdrop, the addons' orange, the part that
matters lit."""
import sys
from PIL import Image, ImageDraw, ImageFilter

S = 256
ORANGE, ORANGE_HI, ORANGE_LO = (255, 158, 56), (255, 214, 150), (178, 110, 39)
BLACK = (0, 0, 0, 255)
# Each toe: centre x, y, half width, half height, lean in degrees, and its claw's tip.
TOES = ((66, 124, 19, 28, 24, (46, 70)), (106, 88, 20, 31, 9, (98, 28)),
        (150, 88, 20, 31, -9, (158, 28)), (190, 124, 19, 28, -24, (210, 70)))
PAD = ((128, 124), (160, 146), (190, 178), (186, 210), (158, 216), (128, 206), (98, 216), (70, 210), (66, 178), (96, 146))


def toe(img, x, y, w, h, lean, fill, grow=0):
    t = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    ImageDraw.Draw(t).ellipse((x - w - grow, y - h - grow, x + w + grow, y + h + grow), fill=fill)
    img.alpha_composite(t.rotate(lean, center=(x, y), resample=Image.BICUBIC))


def blob(points, grow=0):  # the pad: its corners rounded off by a blur and a cut
    m = Image.new("L", (S, S), 0)
    d = ImageDraw.Draw(m)
    d.polygon(points, fill=255)
    m = m.filter(ImageFilter.GaussianBlur(9)).point(lambda v: 255 if v > 104 else 0)
    return m.filter(ImageFilter.MaxFilter(grow * 2 + 1)) if grow else m


def paw(layer, glow):
    for x, y, w, h, lean, tip in TOES:  # claws first, under the toes
        d = ImageDraw.Draw(layer)
        d.polygon(((x - 13, y - 12), (x + 13, y - 12), tip), fill=BLACK)
        d.polygon(((x - 8, y - 14), (x + 8, y - 14), (tip[0], tip[1] + 10)), fill=ORANGE_HI)
        ImageDraw.Draw(glow).polygon(((x - 10, y - 10), (x + 10, y - 10), tip), fill=(255, 158, 56, 170))
    for x, y, w, h, lean, _ in TOES:
        toe(layer, x, y, w, h, lean, BLACK, 6)
        toe(layer, x, y, w, h, lean, ORANGE)
    layer.paste(BLACK, mask=blob(PAD, 6))
    layer.paste(ORANGE + (255,), mask=blob(PAD))
    low = Image.new("L", (S, S), 0)
    ImageDraw.Draw(low).rectangle((0, 192, S, S), fill=255)
    pad = blob(PAD)
    layer.paste(ORANGE_LO + (255,), mask=Image.composite(pad, Image.new("L", (S, S), 0), low))


def render(draw):
    img = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    ImageDraw.Draw(img).ellipse((6, 6, S - 6, S - 6), fill=(12, 10, 8, 235))
    layer = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    glow = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    draw(layer, glow)
    out = Image.alpha_composite(img, glow.filter(ImageFilter.GaussianBlur(10)))
    out = Image.alpha_composite(out, layer)
    mask = Image.new("L", (S, S), 0)
    ImageDraw.Draw(mask).ellipse((6, 6, S - 6, S - 6), fill=255)
    out.putalpha(Image.composite(out.getchannel("A"), Image.new("L", (S, S), 0), mask))
    return out.resize((64, 64), Image.LANCZOS)


small = render(paw)
small.save(sys.argv[1])
if len(sys.argv) < 3:
    sys.exit()
from pathlib import Path
out_dir = Path(sys.argv[2])
small.resize((256, 256), Image.NEAREST).save(out_dir / "preview_big.png")
# What the minimap shows: 20x20 on a green map.
bg = Image.new("RGBA", (40, 40), (90, 110, 80, 255))
bg.alpha_composite(small.resize((20, 20), Image.LANCZOS), (10, 10))
bg.resize((160, 160), Image.NEAREST).save(out_dir / "preview_minimap.png")
