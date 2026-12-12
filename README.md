# typst-slides

Plain-text slide decks written in [Typst](https://typst.app) with [Touying](https://touying-typ.github.io).

Each deck is a folder with a `main.typ`. They all share the look in `common/`:

- `common/theme.typ`: Tufte-style look plus a few shortcuts
  (`#two[..][..]`, `#pic(path("img/x.png"))`, `#q[..][..]`, `#note[..]`)
- `common/fonts/`: ETBembo
- `common/dev.sh`: preview and build script, linked into each deck folder

## Decks

- `raj-presentation-slides`: Kapil Raj, *Relocating Modern Science* (2007)
- `kepler-talk`: Kepler and the wine barrels (1615), in progress

## Usage

Needs Typst ≥ 0.15 and, for live preview, tinymist:

    brew install typst tinymist

From a deck folder:

    ./dev.sh            # live preview of main.typ
    ./dev.sh build      # write main.pdf

## New deck

    mkdir -p my-talk/img
    ln -s ../common/dev.sh my-talk/dev.sh

Start `my-talk/main.typ` with `#import "/common/theme.typ": *`.

## Images

The Raj deck uses some third-party images (book cover, memes) that are not in
this repo, so it does not compile from a fresh clone without them.

## Licence

Fonts in `common/fonts/` are ET Book (MIT, see `common/fonts/LICENSE`).
