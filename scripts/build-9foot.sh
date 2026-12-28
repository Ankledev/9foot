#!/usr/bin/env sh
set -eu

FOOT_REF="${FOOT_REF:-1.24.0}"
SRC_DIR="${SRC_DIR:-$PWD/foot-src}"
BUILD_DIR="${BUILD_DIR:-$SRC_DIR/build-9foot}"
PREFIX_BIN="${PREFIX_BIN:-$HOME/.local/bin}"
REPO_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"

if [ ! -d "$SRC_DIR/.git" ]; then
    git clone --depth 1 --branch "$FOOT_REF" https://codeberg.org/dnkl/foot.git "$SRC_DIR"
fi

git -C "$SRC_DIR" checkout -- input.c render.c 2>/dev/null || true
git -C "$SRC_DIR" apply "$REPO_ROOT/patches/foot-1.24.0-9term-scrollbar.patch"

meson setup "$BUILD_DIR" "$SRC_DIR" --buildtype=release --wipe
ninja -C "$BUILD_DIR"

mkdir -p "$PREFIX_BIN"
cp "$BUILD_DIR/foot" "$PREFIX_BIN/9foot"
printf 'Installed %s/9foot\n' "$PREFIX_BIN"
