#!/usr/bin/env bash
# Prepara el motor: Path of Building 2 (versión fija) + LuaJIT + luautf8.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
VENDOR="$ROOT/vendor"
POB_TAG="${POB_TAG:-v0.28.0}"
LUAJIT_COMMIT="2460b3ff93a1c955de3d62cfc825de7d68dc272e"   # el mismo que usa la CI de PoB

mkdir -p "$VENDOR"
cd "$VENDOR"

if [ ! -d PathOfBuilding-PoE2 ]; then
  GIT_LFS_SKIP_SMUDGE=1 git clone --depth 1 --branch "$POB_TAG" \
    https://github.com/PathOfBuildingCommunity/PathOfBuilding-PoE2
fi

if [ ! -x LuaJIT/src/luajit ]; then
  [ -d LuaJIT ] || git clone https://github.com/LuaJIT/LuaJIT
  (cd LuaJIT && git checkout -q "$LUAJIT_COMMIT" && make -j"$(nproc)")
fi

if [ ! -f luautf8/lua-utf8.so ]; then
  [ -d luautf8 ] || git clone --depth 1 https://github.com/starwing/luautf8
  (cd luautf8 && gcc -O2 -shared -fPIC -I../LuaJIT/src lutf8lib.c -o lua-utf8.so)
fi

echo "Motor listo: PoB2 $POB_TAG"
