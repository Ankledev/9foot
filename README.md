# 9foot

Standalone `foot` v1.24.0 build with a draggable 9term/Acme-style scrollbar on the left.

## Dependencies
- Build: `meson`, `ninja`, C compiler (`gcc`/`clang`), `pkgconf`, `wayland-protocols`
- Libraries: `fcft`, `tllist`, `pixman`, `wayland` (client/cursor), `xkbcommon`, `fontconfig`, `freetype`
- Optional: `utf8proc`, `ncurses` (terminfo), `scdoc` (man pages)

Quick distro examples:
~~~sh
# Arch
sudo pacman -S meson ninja fcft tllist pixman wayland wayland-protocols libxkbcommon fontconfig freetype2 utf8proc ncurses

# Alpine (apk)
doas apk add meson ninja fcft-dev tllist-dev pixman-dev wayland-dev wayland-protocols libxkbcommon-dev fontconfig-dev freetype-dev

# Debian / Ubuntu (use -dev packages)
sudo apt install meson ninja-build libfcft-dev libtllist-dev libpixman-1-dev libwayland-dev wayland-protocols libxkbcommon-dev libfontconfig-dev libfreetype-dev
~~~

## Build & install
~~~sh
git clone https://github.com/Ankledev/9foot.git
cd 9foot
./scripts/build-9foot.sh
~~~
Compiles from the vendored `src/` tree (Meson + Ninja) and installs `~/.local/bin/9foot`. Make sure `~/.local/bin` is in your `PATH`.

## Run
~~~sh
9foot -c config/9term.ini
~~~

## Layout
- `src/` — patched `foot` 1.24.0 source (`input.c`, `render.c`, and upstream files)
- `scripts/build-9foot.sh` — release build and install script
- `config/9term.ini` — starter config
- `patches/foot-1.24.0-9term-scrollbar.patch` — reference diff against upstream `1.24.0`
- `LICENSE` — MIT license
