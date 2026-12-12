#import "/common/theme.typ": *
#show: deck.with(
  title: [Kepler and the wine barrels],
  date: datetime.today(),
  footer: none,
  numbers: false,
)

// Placeholder for text still to come from the Knobloch edition.
// Find what is left with:  grep -n '#todo' main.typ
#let todo(body) = block(
  width: 100%, inset: 0.6em, stroke: (paint: accent, dash: "dashed"),
  text(size: 0.75em, fill: accent)[To add: #body],
)

// Barrel drawn as a cylinder from the side, with the gauging rod
// running from the bung hole to the far bottom edge.
#let barrel(h, d, labels: true) = box(width: h, height: d, {
  place(rect(width: h, height: d, stroke: 2pt + ink))
  place(line(start: (h / 2, 0pt), end: (h / 2, d), stroke: (paint: luma(150), dash: "dashed")))
  place(line(start: (h / 2, 0pt), end: (h, d), stroke: 3pt + accent))
  place(dx: h / 2 - 5pt, dy: -5pt, circle(radius: 5pt, fill: ink))
  if labels {
    place(dx: h / 2 - 40pt, dy: -36pt, box(width: 80pt, align(center, text(size: 0.65em)[bung hole])))
    place(dx: h * 0.79, dy: d * 0.35, text(size: 0.9em, fill: accent)[$L$])
    place(dx: h / 2 - 26pt, dy: d * 0.5, text(size: 0.9em)[$d$])
    place(dx: h * 0.7, dy: d + 8pt, text(size: 0.9em)[$h\/2$])
  }
})

// Volume of a cylinder for a fixed rod length, as a share of the maximum.
// x = length / diameter
#let share(x) = (x / calc.pow(1 + x * x / 4, 1.5)) / (calc.sqrt(2) / calc.pow(1.5, 1.5))
#let curve-plot(w: 560pt, h: 150pt) = box(width: w, height: h, {
  let X(x) = x / 4 * w
  let Y(y) = h - y * h
  place(line(start: (0pt, h), end: (w, h), stroke: 1.5pt + ink))
  place(line(start: (X(calc.sqrt(2)), Y(1)), end: (X(calc.sqrt(2)), h), stroke: (paint: luma(150), dash: "dashed")))
  let pts = range(0, 161).map(i => (X(i / 40), Y(share(i / 40))))
  for (a, b) in pts.zip(pts.slice(1)) { place(line(start: a, end: b, stroke: 3pt + accent)) }
  place(dx: X(calc.sqrt(2)) - 60pt, dy: -30pt, box(width: 120pt, align(center, text(size: 0.65em)[most wine])))
  for (x, l) in ((0, [0]), (1, [1]), (calc.sqrt(2), [$sqrt(2)$]), (2, [2]), (3, [3]), (4, [4])) {
    place(dx: X(x) - 20pt, dy: h + 8pt, box(width: 40pt, align(center, text(size: 0.65em, l))))
  }
})

#title-slide[
  = Kepler and the wine barrels

  _Nova stereometria doliorum vinariorum_ (1615)

  Victor

  #text(size: 0.7em)[#datetime.today().display()]
]

= Kepler

== Where he lived

#pic(path("img/life-map.png"))
#note[Interactive version: #link("https://claude.ai/artifact/2f6rCdAUQxzL95939RDdWL")[Kepler's life map]]

== A life in six dates

#table(
  columns: (auto, 1fr), stroke: none, inset: (x: 0.5em, y: 0.35em),
  [*1571*], [Born in Weil der Stadt],
  [*1600*], [Joins Tycho Brahe in Prague],
  [*1609*], [_Astronomia nova_: the first two planetary laws],
  [*1612*], [Moves to Linz],
  [*1615*], [_Nova stereometria doliorum vinariorum_],
  [*1630*], [Dies in Regensburg],
)
// TODO: check these dates against Knobloch's introduction and add pages with #pp[..]

= Linz

== Why Linz?

- Rudolf II, his patron in Prague, dies in 1612
- Kepler becomes mathematician to the *Estates of Upper Austria*
- He marries Susanna Reuttinger in 1613

#todo[Knobloch on the Linz years, with page numbers.]

== A wedding and some wine

Kepler tells the story himself, in the *dedication*: he buys wine for his household, and the seller measures every cask with a single rod.

#todo[Kepler's own words from the dedication (Knobloch's translation), with page number.]

= The problem

== One rod, one price

#two[
  #v(2.2em)
  #align(center, barrel(310pt, 220pt))
][
  - The rod goes in at the *bung hole*, down to the far edge
  - The wet length $L$ gives the price
  - No one measures the *shape* of the barrel

  #todo[Kepler's description of the method.]
]

== Can that be fair?

Same rod length, same price, but not the same wine:

#v(1.5em)
// Both rods are 200pt long
#align(center, grid(columns: 2, column-gutter: 3em, align: horizon,
  barrel(231pt, 163.3pt, labels: false), barrel(357.8pt, 89.4pt, labels: false),
  grid.cell(inset: (top: 0.6em))[full measure], grid.cell(inset: (top: 0.6em))[less than half the wine],
))

= The mathematics

== Beyond Archimedes

- Archimedes: sphere, cone, cylinder, conoids
- Kepler: *turn* a curve around a line and ask for the volume
- Cut the solid into very many thin pieces and *add them up*

#todo[One worked theorem from the text, e.g. the ring (torus), with theorem number.]

== Which barrel holds the most?

Treat the barrel as a cylinder with diameter $d$ and length $h$:

$ L^2 = d^2 + (h / 2)^2 #h(2em) V = pi / 4 d^2 h = pi / 4 (L^2 h - h^3 / 4) $

#pause
$V$ is largest when $L^2 = 3/4 h^2$, so

$ d^2 = h^2 / 2 #h(1em) "and" #h(1em) h = sqrt(2) d $

#note[Modern notation and calculus, not Kepler's own argument.]

== Why the rod works in Austria

#v(0.8em)
#align(center, curve-plot())
#v(0.6em)
#align(center, text(size: 0.7em)[barrel length ÷ diameter, for a fixed rod length])

#align(center)[The top is *flat*: small errors by the cooper hardly matter.]

== In Kepler's words

#todo[Where Kepler says this about the Austrian barrel, with page number.]

= Looking back

== What to remember

1. An everyday purchase became a *mathematical question*
2. Kepler went beyond Archimedes by *adding up thin pieces*
3. The Austrian rod is a good rule, *for Austrian barrels*

== References

#set text(size: 0.75em)
#bibliography("refs.bib", title: none, full: true, style: "chicago-author-date")
