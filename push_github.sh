#!/bin/bash
cd "/home/Tony/Documentos/EJercicios Moviles III/app_13/flutter_aplicacion_13"

echo "=== git init ==="
git init

echo "=== remote ==="
git remote remove origin 2>/dev/null || true
git remote add origin https://github.com/anthony6514/autonoma-moviles-vehiculo.git

echo "=== add ==="
git add .

echo "=== commit ==="
git commit -m "flutter_aplicacion_13: Firebase Auth + Realtime Database"

echo "=== push ==="
git branch -M main
git push -u origin main --force

echo "=== DONE ==="
