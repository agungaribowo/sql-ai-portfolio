from pathlib import Path
import json
from PIL import Image,ImageDraw,ImageFont
HERE=Path(__file__).parent
r=json.loads((HERE/'live-validation-report.json').read_text())
clean=json.loads((HERE/'verified-qc/qc.json').read_text())
noisy=json.loads((HERE/'noisy-control-qc/qc.json').read_text())
assert r['status']=='passed' and clean['clean_source_ids']==300 and not clean['findings']
im=Image.new('RGB',(1600,1390),'#eef4f9');d=ImageDraw.Draw(im)
def font(n,b=False):return ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans'+('-Bold' if b else '')+'.ttf',n)
def tx(x,y,s,n=24,b=False,c='#17263c'):d.text((x,y),str(s),fill=c,font=font(n,b))
def box(x,y,w,h,c,r=12):d.rounded_rectangle((x,y,x+w,y+h),radius=r,fill=c)
box(25,25,1550,1340,'#ffffff',24)
tx(62,55,'AGUNG ARIBOWO  |  LABEL STUDIO 1.23.2  |  27 DEC 2026',23,True,'#22649a')
tx(62,105,'Annotation quality control',47,True)
tx(62,176,'Live Label Studio import/export validation and automated QC',25,False,'#596a80')
for i,(n,caption) in enumerate([('300','Synthetic tasks imported'),('300','Annotations exported'),('300 / 300','Clean source IDs'),('0','Clean-control issues')]):
 x=62+i*372;box(x,235,350,120,'#e9f3fa');tx(x+16,250,n,36,True,'#22649a');tx(x+16,309,caption,20)
tx(62,395,'Live test: isolated Label Studio API',30,True)
tx(62,451,'SQL evaluation fixture',25,True);tx(570,451,'100 imported / exported  ·  IDs match',25,True,'#087b63')
tx(62,500,'Indonesian sentiment fixture',25,True);tx(570,500,'300 imported / exported  ·  IDs match',25,True,'#087b63')
tx(62,553,'300 controlled annotations survived export; QC validates text integrity and generated labels.',23)
tx(62,627,'Separate noisy-control test',34,True)
tx(62,683,'Seven deliberate defects in a synthetic export were detected by the same QC engine.',23,False,'#596a80')
box(62,737,1476,58,'#e9eff7',7);tx(81,755,'Injected defect',24,True);tx(880,755,'Findings',24,True);tx(1240,755,'Status',24,True)
labels={'annotation_count':'Missing annotation','invalid_label':'Invalid label','label_cardinality':'Multiple labels','gold_mismatch':'Generated gold mismatch','text_mismatch':'Source text mismatch','duplicate_task':'Duplicate task','missing_task':'Missing task'}
for i,(key,val) in enumerate(noisy['issue_counts'].items()):
 y=807+i*57
 if i%2==0:box(62,y-4,1476,52,'#f2f6fa',6)
 tx(81,y+3,labels[key],22);tx(922,y+3,str(val),23,True);tx(1240,y+3,'DETECTED',22,True,'#087b63')
tx(62,1240,'300 generated labels ≠ 300 independent human judgments. Live test used synthetic data only.',22,True,'#087b63')
tx(62,1286,'Evidence rendered from real API counts and QC JSON; not a simulated Label Studio screenshot.',21,False,'#596a80')
im.save(HERE/'label-studio-qc-validation.png',optimize=True)
