"""Áp icon ScanStax (hướng A) vào iOS và Android. Chạy: python tool/apply_icon_scanstax.py"""
import json, os
from PIL import Image
SRC = 'output/2026-12/icon_scanstax/icon_A_xep_bac_1024.png'
img = Image.open(SRC).convert('RGB')
# iOS
ios = 'ios/Runner/Assets.xcassets/AppIcon.appiconset'
meta = json.load(open(f'{ios}/Contents.json'))
for e in meta['images']:
    w = float(e['size'].split('x')[0]) * int(e['scale'].rstrip('x'))
    img.resize((round(w), round(w)), Image.LANCZOS).save(f"{ios}/{e['filename']}")
# Android
res = 'android/app/src/main/res'
bg = (0x0E, 0x15, 0x12)
leg = {'mdpi': 48, 'hdpi': 72, 'xhdpi': 96, 'xxhdpi': 144, 'xxxhdpi': 192}
for k, s in leg.items():
    d = f'{res}/mipmap-{k}'
    os.makedirs(d, exist_ok=True)
    img.resize((s, s), Image.LANCZOS).save(f'{d}/ic_launcher.png')
    fs = round(s * 108 / 48)
    # nền -> trong suốt theo khoảng cách màu, thu nhỏ vào vùng an toàn
    big = img.resize((fs, fs), Image.LANCZOS)
    rgba = Image.new('RGBA', (fs, fs))
    px, out = big.load(), rgba.load()
    for y in range(fs):
        for x in range(fs):
            r, g, b = px[x, y]
            dist = max(abs(r-bg[0]), abs(g-bg[1]), abs(b-bg[2]))
            out[x, y] = (r, g, b, min(255, dist*8))
    inner = round(fs * 0.80)
    canvas = Image.new('RGBA', (fs, fs), (0, 0, 0, 0))
    canvas.paste(rgba.resize((inner, inner), Image.LANCZOS), ((fs-inner)//2, (fs-inner)//2))
    canvas.save(f'{d}/ic_launcher_foreground.png')
