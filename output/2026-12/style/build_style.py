import sys, os, subprocess
out = os.path.dirname(os.path.abspath(__file__))
T = {
 'A': dict(name='A Khay giấy', bg='#F6F2EA', surf='#FFFFFF', pri='#147D64', dark='#0A3F31', acc='#E8833A', line='#E4DDD0', ink='#1B2420', sub='#6B6F69',
           r='18px', shadow='0 6px 14px rgba(10,63,49,.14)', mono='inherit', cam='#2B332F', camtxt='#fff', frame='#E8833A'),
 'B': dict(name='B Tối giản kỹ thuật', bg='#F3F5F7', surf='#FFFFFF', pri='#147D64', dark='#0B1220', acc='#19C37D', line='#D5DAE0', ink='#0B1220', sub='#5B6676',
           r='7px', shadow='none', mono='ui-monospace,Consolas,monospace', cam='#1A2230', camtxt='#fff', frame='#19C37D'),
 'C': dict(name='C Đậm tương phản', bg='#0E1512', surf='#17211C', pri='#147D64', dark='#0A100D', acc='#C8F169', line='#26352D', ink='#F2F7F4', sub='#9DB0A6',
           r='22px', shadow='none', mono='inherit', cam='#0A100D', camtxt='#fff', frame='#C8F169'),
}
def page(k, w):
    t = T[k]
    onacc = '#0E1512' if k=='C' else '#fff'
    css = f"""
*{{box-sizing:border-box;margin:0}}body{{font-family:-apple-system,Roboto,'Segoe UI',sans-serif;background:#888;padding:16px;display:flex;gap:16px;width:max-content}}
.ph{{width:{w}px;height:{int(w*2.05)}px;background:{t['bg']};color:{t['ink']};border-radius:28px;overflow:hidden;position:relative;display:flex;flex-direction:column}}
.top{{padding:16px 18px 8px;display:flex;justify-content:space-between;align-items:center}}
h1{{font-size:20px;font-weight:800}}.sub{{color:{t['sub']};font-size:13px}}
.mono{{font-family:{t['mono']}}}
.card{{background:{t['surf']};border:1px solid {t['line']};border-radius:{t['r']};box-shadow:{t['shadow']};padding:14px;margin:8px 16px}}
.btn{{background:{t['pri'] if k!='C' else t['acc']};color:{onacc};border-radius:{t['r']};padding:15px;text-align:center;font-weight:700;margin:8px 16px;font-size:16px}}
.btn2{{border:1.5px solid {t['pri'] if k!='C' else t['acc']};color:{t['pri'] if k!='C' else t['acc']};border-radius:{t['r']};padding:13px;text-align:center;font-weight:600;margin:8px 16px;font-size:15px}}
.cam{{flex:1;background:{t['cam']};margin:6px 12px;border-radius:{t['r']};position:relative;overflow:hidden}}
.page{{position:absolute;left:14%;right:14%;top:12%;bottom:22%;background:#fff;border-radius:4px;transform:rotate(-2deg);padding:14px}}
.page i{{display:block;height:7px;background:#d9dde0;border-radius:4px;margin:9px 0}}.page i.d{{background:#9aa5ad;width:60%}}
.fr{{position:absolute;left:9%;right:9%;top:8%;bottom:18%;border:{'4px' if k=='C' else '2px'} solid {t['frame']};border-radius:{t['r']};{'border-style:dashed' if k=='B' else ''}}}
.scan{{position:absolute;left:9%;right:9%;top:45%;height:{'3px' if k!='A' else '4px'};background:{t['frame']};box-shadow:0 0 14px {t['frame']}}}
.bar{{height:{'92px' if k=='A' else '84px'};display:flex;align-items:center;justify-content:space-around;{'background:'+t['dark']+';border-radius:28px 28px 0 0' if k=='A' else 'background:'+t['surf']+';border-top:1px solid '+t['line']}}}
.shut{{width:{'74px' if k=='C' else '64px'};height:{'74px' if k=='C' else '64px'};border-radius:50%;background:{t['acc'] if k!='B' else t['surf']};border:{'4px solid '+t['surf'] if k=='A' else ('3px solid '+t['pri'] if k=='B' else '5px solid '+t['surf'])};{'margin-top:-26px' if k=='A' else ''}}}
.sm{{color:{'#fff' if k=='A' else t['ink']};font-size:12px;text-align:center}}
.cnt{{position:absolute;top:12px;right:14px;background:{t['acc']};color:{onacc};font-weight:800;border-radius:20px;padding:5px 12px;font-size:14px}}
.thumbs{{display:grid;grid-template-columns:repeat(3,1fr);gap:10px;padding:6px 16px}}
.th{{aspect-ratio:3/4;background:{t['surf']};border:1px solid {t['line']};border-radius:{'8px' if k!='B' else '4px'};box-shadow:{t['shadow']};padding:8px;position:relative}}
.th i{{display:block;height:4px;background:{t['line']};margin:5px 0;border-radius:2px}}
.th b{{position:absolute;bottom:5px;right:7px;font-size:11px;color:{t['sub']}}}
.ok{{width:76px;height:76px;border-radius:50%;background:{t['pri']};margin:34px auto 10px;display:flex;align-items:center;justify-content:center;color:#fff;font-size:38px}}
.tray{{margin:10px auto 0;width:150px;position:relative;height:84px}}
.tray .p{{position:absolute;left:30px;width:90px;height:64px;background:#fff;border:1px solid {t['line']};border-radius:4px;top:0}}
.tray .t{{position:absolute;left:0;right:0;bottom:0;height:34px;background:{t['pri'] if k!='A' else t['dark']};border-radius:4px 4px 16px 16px}}
.fi{{display:flex;justify-content:space-between;padding:6px 0;font-size:14px;border-bottom:1px solid {t['line']}}}
.lab{{text-align:center;color:#fff;font-size:12px;margin-top:8px}}
"""
    scan = f"""<div class=ph><div class=top><div><h1>Quét lô</h1><div class=sub>Tờ 7 · tự chụp khi nét</div></div><div class=sub>Tự động ●</div></div>
<div class=cam><div class=fr></div><div class=page><i class=d></i><i></i><i></i><i></i><i class=d></i><i></i><i></i></div><div class=scan></div><div class=cnt>7 trang</div></div>
<div class=bar><div class=sm>Thư viện</div><div class=shut></div><div class=sm>Xong ›</div></div></div>"""
    th = ''.join(f'<div class=th><i style="width:70%"></i><i></i><i></i><i style="width:50%"></i><b class=mono>{n}</b></div>' for n in range(1,10))
    rev = f"""<div class=ph><div class=top><div><h1>Xem lại</h1><div class=sub class=mono>9 trang · Clean</div></div><div class=sub>Sắp xếp</div></div>
<div class=thumbs>{th}</div><div style="flex:1"></div><div class=card><div class=fi><span>Bộ lọc</span><b>Clean</b></div><div class=fi style="border:0"><span>Cắt mép</span><b>Tự động</b></div></div><div class=btn>Xuất PDF</div></div>"""
    ex = f"""<div class=ph><div class=ok>✓</div><div style="text-align:center"><h1>Đã xuất PDF</h1><div class=sub style="margin-top:4px">Không watermark</div></div>
<div class=tray><div class=p style="left:20px;top:8px;transform:rotate(-5deg)"></div><div class=p></div><div class=t></div></div>
<div class=card style="margin-top:14px"><div class=fi><span>Tệp</span><b class=mono>Scan_2026-12-12_23-40.pdf</b></div><div class=fi><span>Trang</span><b class=mono>9</b></div><div class=fi style="border:0"><span>Dung lượng</span><b class=mono>1,8 MB</b></div></div>
<div class=btn>Chia sẻ</div><div class=btn2>Mở tệp</div><div class=btn2 style="border-color:{t['line']};color:{t['sub']}">Quét tiếp</div></div>"""
    return f"<!doctype html><meta charset=utf-8><style>{css}</style><body>{scan}{rev}{ex}"
chrome = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
for k in T:
    for w in (360,390,430):
        h = os.path.join(out,'html',f'{k}_{w}.html')
        open(h,'w',encoding='utf-8').write(page(k,w))
        png = os.path.join(out,f'style_{k}_{w}.png')
        W = 3*w+32+32; H = int(w*2.05)+32
        subprocess.run([chrome,'--headless=new','--disable-gpu','--hide-scrollbars',f'--window-size={W},{H}',f'--screenshot={png}','file:///'+h.replace('\\','/')],capture_output=True)
        print(png, os.path.exists(png))
