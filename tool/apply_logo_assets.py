"""Sinh logo cho trong app, splash Android/iOS, icon 512 và feature graphic cho Play. Chạy: python tool/apply_logo_assets.py"""
import os
from PIL import Image, ImageDraw
SRC = 'output/2026-12/icon_scanstax/icon_A_xep_bac_1024.png'
BG = (0x0E, 0x15, 0x12)
img = Image.open(SRC).convert('RGB')

def rounded(im, size, r=0.22):
    im = im.resize((size, size), Image.LANCZOS).convert('RGBA')
    m = Image.new('L', (size*4, size*4), 0)
    ImageDraw.Draw(m).rounded_rectangle((0, 0, size*4-1, size*4-1), int(size*4*r), fill=255)
    im.putalpha(m.resize((size, size), Image.LANCZOS))
    return im

os.makedirs('assets/images', exist_ok=True)
rounded(img, 512).save('assets/images/logo.png')
rounded(img, 128).save('assets/images/logo_small.png')
# Splash Android: logo bo góc ở giữa, nền tối
os.makedirs('android/app/src/main/res/drawable-nodpi', exist_ok=True)
rounded(img, 288).save('android/app/src/main/res/drawable-nodpi/launch_logo.png')
# Splash iOS (storyboard nền trắng, ảnh căn giữa)
ios = 'ios/Runner/Assets.xcassets/LaunchImage.imageset'
for name, s in (('LaunchImage.png', 168), ('LaunchImage@2x.png', 336), ('LaunchImage@3x.png', 504)):
    rounded(img, s).save(f'{ios}/{name}')
# Cửa hàng
out = 'output/2026-12/store_assets'
os.makedirs(out, exist_ok=True)
img.resize((512, 512), Image.LANCZOS).save(f'{out}/play_icon_512.png')
fg = Image.new('RGB', (1024, 500), BG)
fg.paste(rounded(img, 380), (322, 60), rounded(img, 380))
fg.save(f'{out}/play_feature_graphic_1024x500.png')
print('ok')
