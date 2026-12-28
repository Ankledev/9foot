# 9foot

A public build and patch set for [`foot`](https://codeberg.org/dnkl/foot) v1.24.0 that adds a draggable, ring-buffer-aware 9term/Acme-style gutter scrollbar on Wayland.

## What's included
- `patches/foot-1.24.0-9term-scrollbar.patch` — pointer drag/click-to-scroll hooks in `input.c` and ring-safe thumb math + gutter damage in `render.c`
- `scripts/build-9foot.sh` — clones `foot` at `1.24.0`, applies the patch, builds with Meson/Ninja, and installs `~/.local/bin/9foot`
- `config/9term.ini` — minimal high-contrast starter config

## Build & install
~~~sh
./scripts/build-9foot.sh
~~~

## Run
~~~sh
9foot -c config/9term.ini
~~~

## Notes
- Upstream `foot` is licensed under MIT; include a matching `LICENSE` file in this repository before publishing.
- Wayland compositor support for surface damage and pointer button events is required.
