from pathlib import Path
from PIL import Image, ImageDraw
p=Path(__file__).resolve().parent
s=4
im=Image.new('RGBA',(256*s,256*s),(0,0,0,0))
d=ImageDraw.Draw(im)
def box(b,r,fill,outline=None,width=1):
 d.rounded_rectangle(tuple(int(v*s) for v in b),int(r*s),fill=fill,outline=outline,width=width*s)
box((8,8,248,248),54,'#172638')
box((43,48,195,177),24,'#172638','#5EE0C1',12)
d.polygon([(113*s,101*s),(113*s,210*s),(141*s,186*s),(161*s,222*s),(180*s,211*s),(160*s,176*s),(195*s,169*s)],fill='#F7FAFC')
im.resize((512,512),Image.Resampling.LANCZOS).save(p/'altgr-fix.png')
im.resize((256,256),Image.Resampling.LANCZOS).save(p/'altgr-fix.ico',sizes=[(16,16),(20,20),(24,24),(32,32),(48,48),(64,64),(128,128),(256,256)])
(p/'altgr-fix.svg').write_text('<svg xmlns="http://www.w3.org/2000/svg" width="256" height="256" viewBox="0 0 256 256"><rect x="8" y="8" width="240" height="240" rx="54" fill="#172638"/><rect x="43" y="48" width="152" height="129" rx="24" fill="none" stroke="#5ee0c1" stroke-width="12"/><path d="M113 101V210L141 186L161 222L180 211L160 176L195 169Z" fill="#f7fafc"/></svg>',encoding='utf-8')