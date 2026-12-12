"""Xuất bộ icon TrayScan (phương án B khay) từ hình học trong output/2026-12/icon/icon_B_khay.svg."""
import math, os, sys
from PIL import Image, ImageDraw
S = 4  # supersample
BG = (0x14, 0x7D, 0x64, 255)

def rrect(d, x, y, w, h, r, fill, k, rot=None):
    if rot is None:
        d.rounded_rectangle([x*k, y*k, (x+w)*k, (y+h)*k], r*k, fill=fill); return
    ang, cx, cy = rot
    m = Image.new("L", d._image.size, 0)
    md = ImageDraw.Draw(m)
    md.rounded_rectangle([x*k, y*k, (x+w)*k, (y+h)*k], r*k, fill=255)
    m = m.rotate(ang, center=(cx*k, cy*k), resample=Image.BICUBIC)  # PIL: dương = ngược chiều kim đồng hồ
    d._image.paste(Image.new("RGBA", d._image.size, fill), (0, 0), m)

def glyph(size, scale):
    k = size / 1024 * S
    im = Image.new("RGBA", (int(1024*k), int(1024*k)), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    s = scale
    def T(v): return 512 + (v - 512) * s   # scale quanh tâm
    def L(v): return v * s
    # giấy nghiêng (SVG rotate(-17) = ngược chiều kim đồng hồ trên màn -> PIL +17)
    rrect(d, T(372), T(250), L(280), L(420), L(30), (0x8F, 0xD9, 0xC2, 255), k, (17, T(512), T(660)))
    rrect(d, T(372), T(250), L(280), L(420), L(30), (0xC9, 0xEF, 0xE3, 255), k, (-17, T(512), T(660)))
    rrect(d, T(372), T(226), L(280), L(450), L(30), (255, 255, 255, 255), k)
    rrect(d, T(412), T(330), L(200), L(40), L(20), BG, k)
    rrect(d, T(412), T(410), L(130), L(30), L(15), (0xBF, 0xE6, 0xDA, 255), k)
    pts = [(222,590),(802,590),(760,800)]
    # khay: đa giác + góc bo đáy
    def q(p0,c,p1,n=12):
        return [((1-t)**2*p0[0]+2*(1-t)*t*c[0]+t*t*p1[0], (1-t)**2*p0[1]+2*(1-t)*t*c[1]+t*t*p1[1]) for t in [i/n for i in range(n+1)]]
    tray = [(222,590),(802,590),(760,800)] + q((760,800),(755,826),(729,826)) + q((295,826),(269,826),(264,800))
    d.polygon([(T(x)*k, T(y)*k) for x, y in tray], fill=(0x0A, 0x3F, 0x31, 255))
    rrect(d, T(222), T(590), L(580), L(34), L(17), (255, 255, 255, 255), k)
    return im.resize((size, size), Image.LANCZOS)

def main(root):
    # iOS: nền đặc, không alpha
    ios = Image.new("RGB", (1024, 1024), BG[:3])
    g = glyph(1024, 0.88 / 0.88)
    full = Image.new("RGBA", (1024, 1024), BG); full.alpha_composite(glyph(1024, 0.88))
    ios = full.convert("RGB")
    d = os.path.join(root, "ios/Runner/Assets.xcassets/AppIcon.appiconset")
    for f in os.listdir(d):
        if f.endswith(".png"):
            w = Image.open(os.path.join(d, f)).size[0]
            ios.resize((w, w), Image.LANCZOS).save(os.path.join(d, f))
    # Android: legacy + adaptive
    res = os.path.join(root, "android/app/src/main/res")
    legacy = {"mdpi":48,"hdpi":72,"xhdpi":96,"xxhdpi":144,"xxxhdpi":192}
    adaptive = {"mdpi":108,"hdpi":162,"xhdpi":216,"xxhdpi":324,"xxxhdpi":432}
    for q, px in legacy.items():
        full.convert("RGB").resize((px, px), Image.LANCZOS).save(os.path.join(res, f"mipmap-{q}/ic_launcher.png"))
    for q, px in adaptive.items():
        glyph(px, 0.62).save(os.path.join(res, f"mipmap-{q}/ic_launcher_foreground.png"))
    os.makedirs(os.path.join(res, "mipmap-anydpi-v26"), exist_ok=True)
    open(os.path.join(res, "mipmap-anydpi-v26/ic_launcher.xml"), "w").write(
'''<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background"/>
    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>
</adaptive-icon>
''')
    open(os.path.join(res, "values/ic_launcher_background.xml"), "w").write(
'''<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="ic_launcher_background">#147D64</color>
</resources>
''')
    full.convert("RGB").save(os.path.join(root, "output/2026-12/icon/icon_B_khay_final_1024.png")) if os.path.isdir(os.path.join(root,"output/2026-12/icon")) else None
main(sys.argv[1])
