#!/usr/bin/env sh
set -eu

REPO_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
SRC_DIR="${SRC_DIR:-$REPO_ROOT/src}"
PATCH_FILE="${PATCH_FILE:-$REPO_ROOT/patches/foot-1.24.0-9term-scrollbar.patch}"
BUILD_DIR="${BUILD_DIR:-/tmp/9foot-build}"
PREFIX="${PREFIX:-$HOME/.local}"
PREFIX_BIN="${PREFIX_BIN:-$PREFIX/bin}"
PREFIX_SHARE="${PREFIX_SHARE:-$PREFIX/share/9foot}"

[ -d "$SRC_DIR" ] || { printf 'error: source directory not found: %s\n' "$SRC_DIR" >&2; exit 1; }
[ -f "$PATCH_FILE" ] || { printf 'error: patch file not found: %s\n' "$PATCH_FILE" >&2; exit 1; }

apply_patch() {
    if grep -q 'render_acme_gutter_direct' "$SRC_DIR/render.c" 2>/dev/null; then
        printf 'Patch already applied in %s\n' "$SRC_DIR"
        return 0
    fi

    if git -C "$REPO_ROOT" rev-parse --is-inside-work-tree >/dev/null 2>&1 \
        && [ "$SRC_DIR" = "$REPO_ROOT/src" ]; then
        if git -C "$REPO_ROOT" apply --check --directory=src "$PATCH_FILE" >/dev/null 2>&1; then
            git -C "$REPO_ROOT" apply --directory=src "$PATCH_FILE"
            printf 'Applied patch (git --directory=src): %s\n' "$PATCH_FILE"
            return 0
        fi
    fi

    if patch -d "$SRC_DIR" -p1 --forward --dry-run --silent < "$PATCH_FILE" >/dev/null 2>&1; then
        patch -d "$SRC_DIR" -p1 --forward < "$PATCH_FILE"
        printf 'Applied patch (patch -p1): %s\n' "$PATCH_FILE"
    else
        printf 'error: patch failed to apply cleanly: %s\n' "$PATCH_FILE" >&2
        patch -d "$SRC_DIR" -p1 --forward --dry-run < "$PATCH_FILE" || true
        exit 1
    fi
}

apply_patch

meson setup "$BUILD_DIR" "$SRC_DIR" --buildtype=release -Dwerror=false --wipe
ninja -C "$BUILD_DIR"

mkdir -p "$PREFIX_BIN" "$PREFIX_SHARE"
cp "$BUILD_DIR/foot" "$PREFIX_BIN/foot-acme"
cp "$REPO_ROOT/bin/9foot" "$PREFIX_BIN/9foot"
chmod +x "$PREFIX_BIN/foot-acme" "$PREFIX_BIN/9foot"
cp "$REPO_ROOT/config/9foot.ini" "$PREFIX_SHARE/9foot.ini"

printf 'Installed:\n  %s/foot-acme\n  %s/9foot\n  %s/9foot.ini\n' \
    "$PREFIX_BIN" "$PREFIX_BIN" "$PREFIX_SHARE"
