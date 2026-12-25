#!/bin/zsh
# Rebuild the gallery in the web project and copy it into the app, with a few changes for a phone:
# no pinch-zooming the page itself, no long-press callouts, and three.js taken from the app bundle
# (WetPaint/Web/three.min.js) when it is there, otherwise from the CDN.
#   Tools/sync-web.sh            (web project at ~/starry-night; set WEB=... to use another)
set -e
cd "${0:A:h}/.."
WEB=${WEB:-$HOME/starry-night}
(cd "$WEB" && ./make.sh > /dev/null)
python3 -I - "$WEB/index.html" WetPaint/Web/index.html <<'PY'
import sys
src, dst = sys.argv[1], sys.argv[2]
s = open(src, encoding='utf-8').read()
def swap(a, b):
    global s
    if s.count(a) != 1: sys.exit('sync-web: expected exactly one ' + a[:60])
    s = s.replace(a, b)
swap('content="width=device-width, initial-scale=1, viewport-fit=cover"', 'content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no, viewport-fit=cover"')
cdn = 'https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js'
swap('<script src="%s"></script>' % cdn, '<script src="three.min.js"></script>\n<script>window.THREE || document.write(\'<script src="%s"><\\/script>\')</script>' % cdn)
swap('</head>', '<style>html,body{margin:0;background:#0a0d1c;overscroll-behavior:none}*{-webkit-touch-callout:none}</style>\n</head>')
open(dst, 'w', encoding='utf-8').write(s)
print('synced', len(s), 'bytes')
PY
