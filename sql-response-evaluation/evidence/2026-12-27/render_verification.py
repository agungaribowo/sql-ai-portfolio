from pathlib import Path
from collections import Counter
import json, textwrap
from PIL import Image, ImageDraw, ImageFont
HERE=Path(__file__).parent
ROOT=HERE.parents[1]
tasks=json.loads((ROOT/'benchmark.json').read_text())
actual=json.loads((HERE/'oracle-actual-results.json').read_text())
report=json.loads((HERE/'reference-verification.json').read_text())
actual_by_id={x['id']:x['rows'] for x in actual}
assert report['status_counts']=={'correct':100}
assert all(actual_by_id[t['id']]==t['expected_rows'] for t in tasks)
im=Image.new('RGB',(1600,1400),'#eef4f9')
d=ImageDraw.Draw(im)
def font(n,b=False,mono=False):
    f='DejaVuSansMono.ttf' if mono else 'DejaVuSans-Bold.ttf' if b else 'DejaVuSans.ttf'
    return ImageFont.truetype('/usr/share/fonts/truetype/dejavu/'+f,n)
def tx(x,y,s,n=24,b=False,c='#17263c',mono=False):d.text((x,y),str(s),fill=c,font=font(n,b,mono))
def rect(x,y,w,h,fill,r=12):d.rounded_rectangle((x,y,x+w,y+h),radius=r,fill=fill)
rect(25,25,1550,1350,'#ffffff',24)
tx(62,55,'AGUNG ARIBOWO  |  ORACLE 19C  |  27 DEC 2026',23,True,'#22649a')
tx(62,108,'SQL Reference Answer Verification',43,True)
tx(62,173,'Actual Oracle SQL*Plus execution compared with independently calculated fixture results.',23,False,'#596a80')
for i,(n,label) in enumerate([(100,'Oracle queries checked'),(100,'Exact matches'),(720,'Result rows verified'),(0,'Mismatches')]):
    x=62+i*372;rect(x,230,350,120,'#e9f3fa')
    tx(x+16,244,f'{n:,}',40,True,'#22649a');tx(x+16,305,label,20)
tx(62,393,'Coverage',29,True)
counts=Counter(t['difficulty'] for t in tasks)
for i,k in enumerate(['basic','intermediate','advanced']):
    x=62+i*495;rect(x,442,470,75,'#eef5f7')
    tx(x+14,458,f'{k.title()}: {counts[k]}/{counts[k]} passed',25,True,'#087b63')
tx(62,568,'Example: SQL-063  |  LEFT JOIN preserves zero-order customers',30,True)
t=next(x for x in tasks if x['id']=='SQL-063')
tx(62,615,'For region 7, include every customer even when no order exists.',24)
rect(62,663,1476,165,'#142236')
sql='SELECT c.customer_id, COUNT(o.order_id)\nFROM eval_customers c LEFT JOIN eval_orders o ON c.customer_id=o.customer_id\nWHERE c.region_id=7 GROUP BY c.customer_id ORDER BY c.customer_id'
assert ' '.join(sql.split()).replace(', ',',')==t['reference_sql']
for i,line in enumerate(sql.splitlines()): tx(82,681+i*45,line,23,False,'#eff5fc',True)
rect(62,856,1476,58,'#e9eff7')
for x,label in [(82,'Customer ID'),(440,'Expected order count'),(900,'Oracle order count'),(1340,'Check')]:tx(x,873,label,22,True)
for i,(ex,act) in enumerate(zip(t['expected_rows'],actual_by_id[t['id']])):
    yy=932+i*62
    if i%2==0:rect(62,yy-5,1476,55,'#f2f6fa',7)
    tx(82,yy,str(ex[0]),24);tx(440,yy,str(ex[1]),24);tx(900,yy,str(act[1]),24);tx(1340,yy,'PASS',24,True,'#087b63')
tx(62,1208,'Customer 37 has zero orders and is correctly retained. An INNER JOIN or COUNT(*) is not equivalent.',22,True,'#087b63')
tx(62,1263,'Verified reference answers only — not an AI-model accuracy result or human evaluation credential.',22,False,'#596a80')
tx(62,1306,'Evidence rendered from real Oracle results and the stored benchmark; fully synthetic data.',20,False,'#596a80')
im.save(HERE/'oracle-reference-verification.png',optimize=True)
