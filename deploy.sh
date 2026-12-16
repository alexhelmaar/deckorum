#!/bin/sh
# Публикация: копирует игру из deckbuilder/index.html (единственный исходник) и пушит на GitHub Pages.
# Запуск: sh deploy.sh "что поменялось"
set -e
cd "$(dirname "$0")"
cp ../deckbuilder/index.html index.html
# пиксель-арт: только готовые вырезанные 64×64 (без raw/ и preview/)
mkdir -p art/px && cp ../deckbuilder/art/px/*.png art/px/
git add -A
git commit -m "${1:-Update game}

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" || { echo "Нечего публиковать"; exit 0; }
git push
