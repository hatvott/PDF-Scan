"""Dựng 3 hướng icon ScanStax: SVG, PNG 1024/96/48, ảnh ghép xem trước. Chạy: python tool/make_icons_scanstax.py"""
import os, sys
from PIL import Image, ImageDraw, ImageFont
from playwright.sync_api import sync_playwright

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "output", "2026-12", "icon_scanstax")
BG, S1, S2, S3, ACC = "#0E1512", "#2E4038", "#5E7568", "#F2F7F4", "#C8F169"

def svg(body, cx=512):
    g = f'  <g transform="translate(512 512) scale(1.15) translate(-{cx} -512)">' + chr(10) + body + '  </g>' + chr(10)
    return f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024" width="1024" height="1024">' + chr(10) + f'  <rect width="1024" height="1024" fill="{BG}"/>' + chr(10) + g + '</svg>' + chr(10)

def sheet(x, y, w, h, fill, rot=None, pivot=None, rx=34):
    r = f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}"/>'
    if rot is not None:
        r = f'<g transform="rotate({rot} {pivot[0]} {pivot[1]})">{r}</g>'
    return "  " + r + "\n"

def bar(x1, x2, yc, th=56):
    # vạch quét: viền nền để tách khỏi giấy
    return (f'  <rect x="{x1}" y="{yc-th//2}" width="{x2-x1}" height="{th}" rx="{th//2}" fill="{ACC}" '
            f'stroke="{BG}" stroke-width="10" paint-order="stroke"/>\n')

A = (sheet(402, 222, 360, 460, S1) + sheet(332, 282, 360, 460, S2) + sheet(262, 342, 360, 460, S3)
     + bar(222, 662, 572))
P = (512, 740)
B = (sheet(352, 310, 320, 430, S1, -18, P) + sheet(352, 310, 320, 430, S2, 18, P)
     + sheet(352, 310, 320, 430, S3, 0, P) + bar(246, 778, 560))
C = (sheet(382, 242, 260, 440, S1) + sheet(352, 292, 320, 440, S2) + sheet(322, 342, 380, 440, S3)
     + bar(272, 752, 560))
ICONS = {"A_xep_bac": A, "B_xoe_quat": B, "C_xep_nhu": C}
NAMES = {"A_xep_bac": "A  Xếp bậc", "B_xoe_quat": "B  Xòe quạt", "C_xep_nhu": "C  Ló mép"}

os.makedirs(OUT, exist_ok=True)
with sync_playwright() as p:
    br = p.chromium.launch()
    pg = br.new_page(viewport={"width": 1024, "height": 1024})
    for k, body in ICONS.items():
        s = svg(body, 492 if k.startswith('A') else 512)
        open(f"{OUT}/icon_{k}.svg", "w", encoding="utf-8").write(s)
        pg.set_content(f'<body style="margin:0">{s}</body>')
        pg.screenshot(path=f"{OUT}/_tmp.png")
        im = Image.open(f"{OUT}/_tmp.png").convert("RGB")  # không alpha (iOS)
        im.save(f"{OUT}/icon_{k}_1024.png")
        im.resize((96, 96), Image.LANCZOS).save(f"{OUT}/icon_{k}_96.png")
        im.resize((48, 48), Image.LANCZOS).save(f"{OUT}/icon_{k}_48.png")
    br.close()
os.remove(f"{OUT}/_tmp.png")

def masked(k, size, edge=None):
    im = Image.open(f"{OUT}/icon_{k}_1024.png").convert("RGBA").resize((size*4, size*4), Image.LANCZOS)
    m = Image.new("L", im.size, 0)
    ImageDraw.Draw(m).rounded_rectangle([0, 0, im.width-1, im.height-1], int(im.width*0.2237), fill=255)
    im.putalpha(m)
    if edge:
        ImageDraw.Draw(im).rounded_rectangle([0, 0, im.width-1, im.height-1], int(im.width*0.2237), outline=edge, width=4)
    return im.resize((size, size), Image.LANCZOS)

f = lambda s: ImageFont.truetype("C:/Windows/Fonts/arial.ttf", s)
W, pad, big = 1260, 30, 360
H = 2*(big+60) + 2*(96+70) + 60
canvas = Image.new("RGB", (W, H), "#F3F5F7")
d = ImageDraw.Draw(canvas)
d.rectangle([0, H//2, W, H], fill="#070B09")
y0s = [pad+30, H//2+pad+30]
for row, (y0, fg, edge) in enumerate(zip(y0s, ["#111827", "#F2F7F4"], ["#D5DAE0", "#26332C"])):
    for i, k in enumerate(ICONS):
        x = pad + i*(big+pad) + 10
        d.text((x, y0-26), NAMES[k], fill=fg, font=f(20))
        canvas.paste(masked(k, big, edge), (x, y0), masked(k, big, edge))
        for j, s in enumerate((96, 48)):
            xx = x + j*(96+40)
            yy = y0 + big + 30
            canvas.paste(masked(k, s, edge), (xx, yy), masked(k, s, edge))
            d.text((xx, yy+s+6), f"{s} px", fill=fg, font=f(14))
canvas.save(f"{OUT}/xem_truoc_3_phuong_an.png")
print("ok", canvas.size)
