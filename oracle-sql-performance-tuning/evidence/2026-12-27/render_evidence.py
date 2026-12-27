"""Generate evidence views from the saved, unedited Oracle SQL*Plus results."""
import csv, html, re
from pathlib import Path
HERE=Path(__file__).resolve().parent
T=(HERE/'oracle-benchmark-transcript.txt').read_text()
blocks={}
for m in re.finditer(r'=== CASE (BASELINE|OPTIMIZED) ([a-z_]+) ===\n(.*?)=== END CASE ===',T,re.S):
    phase,name,content=m.groups()
    metric=re.search(r'METRIC\|[^|]+\|[^|]+\|([\d.]+)\|(\d+)',content)
    plan=re.search(r'(Plan hash value:.*?)(?:\n\s*\d+ rows selected\.)',content,re.S)
    assert metric and plan,(phase,name)
    blocks[(name,phase)]={'sql':re.search(r'SQL: (.+)',content).group(1),'ms':float(metric[1]),'rows':int(metric[2]),'plan':plan[1].strip().expandtabs(8),
      'hash':re.search(r'Plan hash value: (\d+)',content)[1]}
equiv={name:int(n) for name,n in re.findall(r'EQUIVALENCE\|([a-z_]+).*?DIFFERENCES\s*\n-+\s*\n\s*(\d+)',T,re.S)}
assert len(blocks)==20 and len(equiv)==10 and all(v==0 for v in equiv.values())
assert re.search(r'FULL_SUMMARY_ROWS\s*\n-+\s*\n\s*1000000',T) and re.search(r'FULL_SUMMARY_MISMATCHES\s*\n-+\s*\n\s*0',T)
names=[name for (name,phase) in blocks if phase=='BASELINE']
def fmt(ms):
    return 'Below timer resolution*' if ms==0 else f'{ms:.0f} ms'
with (HERE/'benchmark-results.csv').open('w',newline='') as f:
    w=csv.writer(f);w.writerow(['case','baseline_median_ms','optimized_median_ms_recorded','optimized_below_timer_resolution','result_rows_baseline','result_rows_optimized','set_differences','baseline_plan_hash','optimized_plan_hash'])
    for n in names:
        b,a=blocks[n,'BASELINE'],blocks[n,'OPTIMIZED']
        w.writerow([n,b['ms'],a['ms'],a['ms']==0,b['rows'],a['rows'],equiv[n],b['hash'],a['hash']])
e=html.escape
title=lambda n:n.replace('_',' ').title()
rows=''.join(f'<tr><td>{e(title(n))}</td><td>{fmt(blocks[n,"BASELINE"]["ms"])}</td><td class="{"regress" if blocks[n,"OPTIMIZED"]["ms"]>blocks[n,"BASELINE"]["ms"] else "good"}">{fmt(blocks[n,"OPTIMIZED"]["ms"])}</td><td>0</td><td>{"Changed" if blocks[n,"BASELINE"]["hash"]!=blocks[n,"OPTIMIZED"]["hash"] else "Same"}</td></tr>' for n in names)
css="""*{box-sizing:border-box}body{margin:0;background:#edf2f7;font:16px system-ui;color:#17263c}main{width:1160px;margin:28px auto}section{background:white;border:1px solid #dce5ef;border-radius:14px;padding:24px;margin:24px 0}h1{font-size:32px;letter-spacing:-.8px;margin:8px 0}h2{font-size:25px;margin:0 0 10px}h3{margin:5px 0 14px;font-size:18px}.sub{color:#53647b}.label{font-size:12px;font-weight:700;letter-spacing:1.6px;color:#226494}.metrics{display:flex;gap:14px;margin:18px 0}.metric{background:#eef6fc;flex:1;padding:14px;border-radius:8px}.metric strong{display:block;font-size:24px;color:#0b526c}small{display:block;color:#53647b;margin-top:10px}.plan{background:#142236;color:#f0f4f8;padding:16px;border-radius:10px;overflow:hidden;margin:12px 0;font:14px/1.48 'DejaVu Sans Mono',monospace;white-space:pre-wrap;overflow-wrap:anywhere}.query{font:14px/1.5 'DejaVu Sans Mono',monospace;background:#f1f5f9;padding:12px;white-space:pre-wrap;border-radius:6px;overflow-wrap:anywhere}.phase{border-top:1px solid #e2e8f0;padding-top:14px;margin:16px 0}.phase-header{display:flex;justify-content:space-between;align-items:center}.good{color:#087c62;font-weight:700}.regress{color:#a44d15;font-weight:700}table{border-collapse:collapse;width:100%;font-size:15px}th{text-align:left;background:#edf2f7}th,td{padding:10px 12px;border-bottom:1px solid #dce5ef}.badge{background:#e1f5ed;color:#0b7358;border-radius:20px;padding:7px 12px;font-weight:700;font-size:13px}"""
summary=f"""<section id="summary"><div class="label">AGUNG ARIBOWO · DATABASE ENGINEERING · VERIFIED RUN</div><h1>Oracle SQL Performance Tuning</h1><p class="sub">Oracle Database 19c Enterprise Edition 19.3 · local synthetic retail lab · 27 December 2026</p><div class="metrics"><div class="metric"><strong>1,000,000</strong>orders</div><div class="metric"><strong>3,000,000</strong>order items</div><div class="metric"><strong>10 / 10</strong>query pairs equivalent</div><div class="metric"><strong>0</strong>PL/SQL summary differences</div></div><table><thead><tr><th>Query case</th><th>Baseline median</th><th>Optimized median</th><th>Set differences</th><th>Plan hash</th></tr></thead><tbody>{rows}</tbody></table><small>Five warmed server-side executions per query, with full result fetch into PL/SQL collections; no cache flush. * Recorded 0.000 ms denotes timing precision, not zero elapsed time. Cost estimates are not runtime. Region count regressed slightly (27 → 29 ms); do not infer universal improvement.</small><small>Rendered from the actual SQL*Plus transcript. This is an evidence view, not a fabricated SQL Developer interface.</small></section>"""
cards=[]
for n in names:
    b,a=blocks[n,'BASELINE'],blocks[n,'OPTIMIZED']
    card=f'<section id="{n}"><div class="label">ORACLE 19C · SQL*Plus / DBMS_XPLAN · 27 DEC 2026</div><h2>{e(title(n))}</h2><p class="sub">Synthetic retail dataset · 1,000,000 orders · 3,000,000 items</p><span class="badge">0 set differences · {b["rows"]} → {a["rows"]} result rows</span>'
    for ph,part in [('BASELINE',b),('OPTIMIZED',a)]:
        card+=f'<div class="phase"><div class="phase-header"><h3>{ph.title()}</h3><strong>{e(fmt(part["ms"]))}</strong></div><pre class="query">{e(part["sql"])}</pre><pre class="plan">{e(part["plan"])}</pre></div>'
    card+='<small>SQL and DBMS_XPLAN output from the real Oracle session. These are estimated execution plans, not actual cursor statistics. Recorded zero denotes timing precision.</small></section>'
    cards.append(card)
doc='<!doctype html><html lang="en"><meta charset="utf-8"><title>Oracle Evidence | Agung Aribowo</title><style>'+css+'</style><main>'+summary+''.join(cards)+'</main></html>'
(HERE/'evidence-report.html').write_text(doc)

# Evidence images are faithful renders of the saved transcript, not simulated
# screen captures of a database GUI. The HTML report remains browsable.
from PIL import Image, ImageDraw, ImageFont
import textwrap
def font(size,mono=False,bold=False):
    name="DejaVuSansMono.ttf" if mono else ("DejaVuSans-Bold.ttf" if bold else "DejaVuSans.ttf")
    return ImageFont.truetype("/usr/share/fonts/truetype/dejavu/"+name,size)
W=1700
NAVY="#142236"; MUTED="#5a6b82"; BG="#f0f5fa"; GREEN="#087b63"; ACCENT="#22649a"; WHITE="#ffffff"
def add(draw,xy,text,size=25,bold=False,color="#17263c",mono=False):
    draw.text(xy,text,font=font(size,mono,bold),fill=color)
def box(draw,xy,fill,r=16):
    draw.rounded_rectangle(xy,radius=r,fill=fill)
def plan_lines(plan):
    return [s.expandtabs(8) for s in plan.splitlines()]
def wrap_sql(sql):
    return textwrap.wrap(sql,width=125,break_long_words=False,break_on_hyphens=False)
for n in names:
    b,a=blocks[n,"BASELINE"],blocks[n,"OPTIMIZED"]
    h=270
    for part in (b,a):
        h+=145+len(wrap_sql(part["sql"]))*28+len(plan_lines(part["plan"]))*27+48
    h+=110
    im=Image.new("RGB",(W,h),BG);d=ImageDraw.Draw(im)
    box(d,(25,25,W-25,h-25),WHITE)
    add(d,(62,52),"AGUNG ARIBOWO  |  ORACLE 19C  |  27 DEC 2026",23,True,ACCENT)
    add(d,(62,102),title(n),49,True)
    add(d,(62,171),"1,000,000 orders  •  3,000,000 items  •  0 set differences",24,False,GREEN)
    add(d,(62,210),f"Actual result rows: {b['rows']:,} → {a['rows']:,}",22,False,MUTED)
    y=264
    for label,part in (("BASELINE",b),("OPTIMIZED",a)):
        add(d,(62,y),label,29,True,ACCENT)
        add(d,(1020,y),fmt(part["ms"]),24,True,GREEN if label=="OPTIMIZED" and part["ms"]<=b["ms"] else MUTED)
        y+=44
        q=wrap_sql(part["sql"])
        box(d,(60,y,W-60,y+24+len(q)*28),"#e9f0f8",8)
        for j,line in enumerate(q): add(d,(78,y+11+j*28),line,18,False,NAVY,True)
        y+=24+len(q)*28+16
        lines=plan_lines(part["plan"])
        fs=18
        while max((font(fs,True).getlength(line) for line in lines),default=0)>W-156:fs-=1
        box(d,(60,y,W-60,y+len(lines)*27+30),NAVY,10)
        for j,line in enumerate(lines): add(d,(78,y+13+j*27),line,fs,False,"#edf3fa",True)
        y+=len(lines)*27+55
    add(d,(62,y+7),"Evidence image rendered from the actual Oracle SQL*Plus / DBMS_XPLAN transcript.",20,False,MUTED)
    add(d,(62,y+37),"EXPLAIN PLAN is an optimizer estimate. Recorded 0.000 ms denotes timer precision.",20,False,MUTED)
    im.save(HERE/("plan-"+n.replace("_","-")+".png"),optimize=True)
h=1200; im=Image.new("RGB",(W,h),BG);d=ImageDraw.Draw(im);box(d,(25,25,W-25,h-25),WHITE)
add(d,(65,51),"AGUNG ARIBOWO  |  ORACLE 19C  |  27 DEC 2026",23,True,ACCENT)
add(d,(65,102),"Oracle SQL benchmark evidence",46,True)
add(d,(65,172),"Oracle 19.3 • local synthetic retail database • 5 warmed executions per query",24,False,MUTED)
for i,(value,caption) in enumerate([("1,000,000","orders"),("3,000,000","order items"),("10 / 10","equivalent query pairs"),("0","PL/SQL differences")]):
    x=65+i*395;box(d,(x,235,x+375,340),"#e8f2fb");add(d,(x+18,250),value,32,True,ACCENT);add(d,(x+18,298),caption,20,False,MUTED)
y=374
box(d,(65,y,W-65,y+55),"#e9eff7",7)
for x,label in [(83,"Query case"),(510,"Baseline"),(775,"Optimized"),(1170,"Differences"),(1425,"Plan hash")]:add(d,(x,y+13),label,22,True)
y+=64
for i,n in enumerate(names):
    b,a=blocks[n,"BASELINE"],blocks[n,"OPTIMIZED"]
    if i%2==0:box(d,(65,y-5,W-65,y+48),"#f4f7fb",6)
    add(d,(83,y+5),title(n),23)
    add(d,(510,y+5),fmt(b["ms"]),23)
    add(d,(775,y+5),fmt(a["ms"]),22,True,GREEN if a["ms"]<=b["ms"] else "#a44d15")
    add(d,(1205,y+5),"0",23,True,GREEN)
    add(d,(1425,y+5),"Changed" if b["hash"]!=a["hash"] else "Same",21)
    y+=54
add(d,(65,1015),"* Recorded 0.000 ms is below measurement resolution; not zero execution time.",22,False,MUTED)
add(d,(65,1052),"Region count regressed slightly (27 → 29 ms). No universal speedup is claimed.",22,False,MUTED)
add(d,(65,1089),"Results are server-side elapsed medians; no cache flush. Evidence from real SQL*Plus transcript.",21,False,MUTED)
im.save(HERE/"benchmark-summary.png",optimize=True)
print("Created actual-data CSV, HTML report and",len(names)+1,"evidence PNGs.")
