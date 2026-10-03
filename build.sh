#!/usr/bin/env bash
# Compila Eco en release con el frontend (ui/) incrustado y deja un único exe en dist/Eco.exe.
# Sin instalador. Uso: ./build.sh   (desde git-bash)
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PATH="$HOME/.cargo/bin:$PATH"

if [ ! -f "$ROOT/ui/index.html" ]; then
  echo "AVISO: falta ui/index.html; el exe se compilará con un frontend vacío." >&2
fi

cd "$ROOT/src-tauri"
# `custom-protocol` (activo por defecto) incrusta ../ui en el binario.
cargo build --release --features custom-protocol

mkdir -p "$ROOT/dist"
cp -f "$ROOT/src-tauri/target/release/eco.exe" "$ROOT/dist/Eco.exe"
SIZE=$(stat -c %s "$ROOT/dist/Eco.exe" 2>/dev/null || wc -c < "$ROOT/dist/Eco.exe")
echo "Listo: $ROOT/dist/Eco.exe ($SIZE bytes)"
