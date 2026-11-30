"""Extract only image components from the original Figma PNG export.
Usage: python tools/extract_assets.py "Event Booking App- EventHub (Community) (Community).zip"
Requires Pillow. No full-screen screenshots are used as UI.
"""
import sys, zipfile, io
from pathlib import Path
from PIL import Image
out=Path(__file__).resolve().parents[1]/'assets'/'images'
out.mkdir(parents=True,exist_ok=True)
with zipfile.ZipFile(sys.argv[1]) as z:
 def save(name,source,box=None):
  im=Image.open(io.BytesIO(z.read(source)))
  if box: im=im.crop(tuple(round(x*3) for x in box))
  im.save(out/(name+'.png'))
 for n,s in [('intro1','Group 33331-2.png'),('intro2','Group 33331-1.png'),('intro3','Group 33331.png')]: save(n,s)
 save('logo','Sign in.png',(157,72,217,132))
 save('google','Sign in.png',(95,614,124,644))
 save('facebook','Sign in.png',(86,686,118,719))
 for n,b in [('flowers',(32,111,111,203)),('jazz',(32,229,111,322)),('women',(32,347,111,440)),('kids',(32,465,111,558)),('shoes',(32,584,111,676)),('gala',(32,703,111,796))]:save(n,'See All Events.png',b)
 save('homeflowers','Home.png',(33,271,251,403))
 save('homeshoes','Home.png',(286,271,375,403))
 save('invite','Home.png',(155,546,352,673))
 save('concert','Event Details.png',(0,83,375,190))
 save('organizer','Event Details.png',(24,526,68,571))
 save('profile','My Profile.png',(139,109,235,205))
 for i,y in enumerate([116,223,285,391,453,515,622]):save('avatar'+str(i),'Notification.png',(24,y,69,y+45))
print('Assets extracted to',out)
