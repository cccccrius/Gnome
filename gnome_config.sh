gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'fr+azerty')]"
sudo apt purge -y rhythmbox totem && sudo apt install -y curl wget bzip2 xournal ofono exfatprogs openjdk-21-jre pdfsam imagemagick gparted gufw nwipe libfuse2t64 hdparm snap snapd detox libavcodec-extra61 libavcodec-extra gstreamer1.0-plugins-bad gstreamer1.0-plugins-ugly gstreamer1.0-plugins-ugly unrar rar fonts-liberation ttf-mscorefonts-installer okular cifs-utils onlyoffice-desktopeditors vlc x264 x265 flatpak transmission-gtk gnome-software gnome-packagekit gnome-tweaks gnome-software-plugin-flatpak gnome-software-plugin-snap gnome-software-plugin-fwupd gnome-software-plugin-deb gnome-shell-extension-manager gnome-weather dconf-editor 7zip p7zip-full p7zip-rar file-roller
sudo apt autoremove

#thumbnails
sudo apt install -y ffmpeg ffmpegthumbnailer gstreamer0.10-ffmpeg
rm ~/.thumbnails/fail/gnome-thumbnail-factory/*
rm ~/.thumbnails/normal/*

then made a change in /usr/share/thumbnailers/totem.thumbnailer

from this:

[Thumbnailer Entry]
TryExec=/usr/bin/totem-video-thumbnailer
Exec=/usr/bin/totem-video-thumbnailer -s %s %u %o

to this:

[Thumbnailer Entry]
TryExec=ffmpegthumbnailer
Exec=ffmpegthumbnailer -s %s -i %i -o %o -c png -f -t 10
And exited nautilus:

nautilus -q
It is all working great now. Hope it helps!

If thumbnails still fail to generate, you might need to add the following to /usr/share/thumbnailers/totem.thumbnailer:

MimeType=application/mxf;application/ogg;application/ram;application/sdp;application/vnd.ms-wpl;application/vnd.rn-realmedia;application/x-extension-m4a;application/x-extension-mp4;application/x-flash-video;application/x-matroska;application/x-netshow-channel;application/x-ogg;application/x-quicktimeplayer;application/x-shorten;image/vnd.rn-realpix;image/x-pict;misc/ultravox;text/x-google-video-pointer;video/3gpp;video/dv;video/fli;video/flv;video/mp2t;video/mp4;video/mp4v-es;video/mpeg;video/msvideo;video/ogg;video/quicktime;video/vivo;video/vnd.divx;video/vnd.rn-realvideo;video/vnd.vivo;video/webm;video/x-anim;video/x-avi;video/x-flc;video/x-fli;video/x-flic;video/x-flv;video/x-m4v;video/x-matroska;video/x-mpeg;video/x-ms-asf;video/x-ms-asx;video/x-msvideo;video/x-ms-wm;video/x-ms-wmv;video/x-ms-wmx;video/x-ms-wvx;video/x-nsv;video/x-ogm+ogg;video/x-theora+ogg;video/x-totem-stream;audio/x-pn-realaudio;audio/3gpp;audio/ac3;audio/AMR;audio/AMR-WB;audio/basic;audio/midi;audio/mp2;audio/mp4;audio/mpeg;audio/ogg;audio/prs.sid;audio/vnd.rn-realaudio;audio/x-aiff;audio/x-ape;audio/x-flac;audio/x-gsm;audio/x-it;audio/x-m4a;audio/x-matroska;audio/x-mod;audio/x-mp3;audio/x-mpeg;audio/x-ms-asf;audio/x-ms-asx;audio/x-ms-wax;audio/x-ms-wma;audio/x-musepack;audio/x-pn-aiff;audio/x-pn-au;audio/x-pn-wav;audio/x-pn-windows-acm;audio/x-realaudio;audio/x-real-audio;audio/x-sbc;audio/x-speex;audio/x-tta;audio/x-wav;audio/x-wavpack;audio/x-vorbis;audio/x-vorbis+ogg;audio/x-xm;application/x-flac;

https://askubuntu.com/questions/2608/nautilus-video-thumbnails-without-totem
