#!/bin/zsh
cd -- "$(dirname -- "$0")" || exit 1
print 'Prompt Kitchen is running at http://127.0.0.1:4173/'
python3 -m http.server 4173 --bind 127.0.0.1
