# 9foot

`foot` v1.24.0 with a draggable 9term/Acme scrollbar on the left.

## Install
~~~sh
git clone https://github.com/Ankledev/9foot.git
cd 9foot
./scripts/build-9foot.sh
~~~
That puts the binary at `~/.local/bin/9foot`.

## Run
~~~sh
9foot -c config/9term.ini
~~~

## What's in here
- `patches/foot-1.24.0-9term-scrollbar.patch` — the `input.c` and `render.c` changes
- `scripts/build-9foot.sh` — clones `foot` 1.24.0, patches it, builds it, installs it
- `config/9term.ini` — basic white/black config
