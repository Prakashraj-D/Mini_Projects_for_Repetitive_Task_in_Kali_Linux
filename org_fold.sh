#!/bin/bash
mkdir -p ~/Downloads/{Images,Documents,Music,Videos,Archives}
mv ~/Downloads/*.{jpg,jpeg,png,gif,bmp,tiff,svg} ~/Downloads/Images/ 2>/dev/null
mv ~/Downloads/*.{pdf,doc,docx,xls,xlsx,ppt,pptx,txt,odt} ~/Downloads/Documents/ 2>/dev/null
mv ~/Downloads/*.{mp3,wav,flac,aac} ~/Downloads/Music/ 2>/dev/null
mv ~/Downloads/*.{mp4,mkv,avi,mov} ~/Downloads/Videos/ 2>/dev/null
mv ~/Downloads/*.{zip,rar,tar.gz,7z,tar.xz,der,deb} ~/Downloads/Archives/ 2>/dev/null
