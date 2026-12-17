# Music (MPD + rmpc)

Terminal lossless setup: MPD plays FLAC from ~/Music, rmpc is the UI (kitty album art, F2/F3 volume via kitty remap).

- mpd.conf -> ~/.config/mpd/mpd.conf (direct ALSA to the Jcally dongle hw:CARD=HiFiAudio; Pulse fallback commented)
- rmpc-config.ron -> ~/.config/rmpc/config.ron
- Install: scripts/setup-music.sh
- kitty F2/F3 remap lives in ../kitty/kitty.conf
