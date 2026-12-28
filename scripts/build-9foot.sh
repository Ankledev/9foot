#!/usr/bin/env sh
set -eu

REPO_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
SRC_DIR="$REPO_ROOT/src"
BUILD_DIR="${BUILD_DIR:-$SRC_DIR/build-9foot}"
PREFIX_BIN="${PREFIX_BIN:-$HOME/.local/bin}"

meson setup "$BUILD_DIR" "$SRC_DIR" --buildtype=release --wipe
ninja -C "$BUILD_DIR"

mkdir -p "$PREFIX_BIN"
cp "$BUILD_DIR/foot" "$PREFIX_BIN/9foot"
printf 'Installed %s/9foot\n' "$PREFIX_BIN"
