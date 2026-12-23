#!/bin/zsh
# Copia la biblioteca 3D y la sube a GitHub Pages (https://juliangerardi.github.io/capilatis-3d/)
set -e
SRC=~/Desktop/Claude/capilatis-brillo-extremo-3d/fotos-producto/linea-completa
cd "${0:A:h}"
rsync -a --delete --exclude '.git/' --exclude '.nojekyll' --exclude 'publicar.sh' --exclude '.gitignore' --exclude '.DS_Store' "$SRC/" ./
touch .nojekyll
git add -A
git diff --cached --quiet && { echo "Sin cambios"; exit 0; }
git commit -qm "Actualizar biblioteca 3D $(date '+%Y-%m-%d %H:%M')"
git push -q
