// Shared look and shortcuts for all decks in this repo.
// Import from a deck with:  #import "/common/theme.typ": *
// (the leading / means the typst-slides folder, because dev.sh sets --root there)
// Images passed to #pic, #fig and #picslide need path(..), so that Typst looks
// in the deck's folder and not in common/.

#import "@preview/touying:0.8.0": *
#import themes.simple: *

// ---- Look ---------------------------------------------------------------

#let ink = rgb("#111111")
#let paper = rgb("#fffff8")   // Tufte cream
#let accent = rgb("#7a0000")  // dark red, for emphasis only

#let deck(
  title: none,
  author: "Victor Azmanov",
  date: none,
  footer: auto,   // auto = your name; none = empty; or any content
  numbers: true,  // slide numbers bottom right
  body,
) = {
  set document(title: title, author: author)
  set text(font: "Georgia", size: 26pt, fill: ink)
  set page(fill: paper)
  set par(justify: false, leading: 0.7em)
  set list(marker: [–])
  show strong: set text(fill: accent)
  show link: set text(fill: accent)

  show: simple-theme.with(
    aspect-ratio: "16-9",
    primary: accent,
    footer: if footer == auto { text(size: 0.6em, fill: luma(120), author) } else { footer },
    footer-right: if numbers { context utils.slide-counter.display() + " / " + utils.last-slide-number } else { none },
    config-info(title: title, author: author, date: date),
  )
  body
}

// ---- Shortcuts (your own vocabulary) ----------------------------------

// Two columns:  #two[left][right]
#let two(a, b, ratio: (1fr, 1fr)) = block(width: 100%, height: 1fr,
  grid(columns: ratio, rows: 100%, gutter: 1.5em, a, b))

// Figure with optional caption:  #fig(path("img/x.jpg"), cap: [Source])
#let fig(path, width: 100%, cap: none) = figure(
  image(path, width: width),
  caption: if cap != none { text(size: 0.6em, cap) },
)

// Big quotation slide body:  #q[Text][Who, when]
#let q(body, who) = align(center + horizon)[
  #block(width: 85%)[
    #text(size: 1.2em, style: "italic")["#body"]
    #v(0.5em)
    #align(right, text(size: 0.7em)[— #who])
  ]
]

// Small grey note pinned to the bottom of the slide (credits, references).
// Several notes stack; the content above shrinks to leave room.
#let note(body) = place(bottom + left, float: true, clearance: 0.3em,
  text(size: 0.5em, fill: luma(130), body))

// ---- Images: no sizes needed -----------------------------------------

// Fit an image into all the space that is left, keeping its shape.
//   #pic(path("img/x.png"))             alone on a slide, or inside #two[..][..]
//   #pic(path("img/x.png"), cap: [..])  with a small caption underneath
#let pic(path, cap: none) = block(width: 100%, height: 1fr, layout(size => {
  let h = if cap == none { size.height } else { size.height - 1.2em }
  align(center, image(path, width: size.width, height: h, fit: "contain"))
  if cap != none { align(center, text(size: 0.55em, fill: luma(110), cap)) }
}))

// A whole slide that is just one image, no title:  #picslide(path("img/x.png"))
#let picslide(path) = centered-slide(
  config: config-page(margin: 1em),
  image(path, width: 100%, height: 100%, fit: "contain"),
)

// Page reference, small and grey so it doesn't compete with the text:
//   #pp[225–26]  ->  (pp. 225–26)      #pp[223]  ->  (p. 223)
#let pp(body) = {
  let s = if type(body) == str { body } else { body.text }
  let label = if s.contains("–") or s.contains("-") { "pp. " } else { "p. " }
  text(size: 0.55em, fill: luma(130))[(#label#s.replace("-", "–"))]
}

// Two-by-two grid filling the rest of the slide:  #four[..][..][..][..]
#let four(a, b, c, d) = block(width: 100%, height: 1fr, grid(
  columns: (1fr, 1fr), rows: (1fr, 1fr), gutter: 1em, a, b, c, d,
))

#let source = note   // old name, same thing

// Inline reference, small and muted, in brackets:  #cit[Sponsel 2016, 254]
// (#pp is the same style for page numbers only)
#let cit(body) = text(size: 0.55em, fill: luma(130))[(#body)]
