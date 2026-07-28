#import "../../lib.typ": theme-color-dark, border-soft

#let paper-title(title, author: none, affiliation: none, date: datetime.today()) = block(
  width: 100%,
  below: 1.1cm,
)[
  #align(center)[
    #text(size: 18pt, weight: "bold", fill: theme-color-dark)[#title]
    #v(0.45cm)
    #if author != none { text(size: 10.5pt, author) }
    #if affiliation != none {
      v(0.15cm)
      text(size: 9pt, fill: gray.darken(15%), affiliation)
    }
    #v(0.15cm)
    #text(size: 8.5pt, fill: gray.darken(15%))[#date.display("[year]-[month]-[day]")]
  ]
  #v(0.55cm)
  #line(length: 100%, stroke: 0.6pt + border-soft)
]

#let abstract-block(keywords: none, body) = block(
  width: 86%,
  inset: (x: 0pt, y: 4pt),
  above: 0.2cm,
  below: 0.9cm,
)[
  #align(center)[#text(size: 10pt, weight: "bold")[摘 要]]
  #v(0.25cm)
  #set text(size: 9.5pt)
  #set par(justify: true, first-line-indent: 2em, leading: 0.9em)
  #body
  #if keywords != none {
    v(0.25cm)
    text(size: 9pt)[*关键词：* #keywords]
  }
]

#let definition(title, body) = block(
  width: 100%,
  stroke: (left: 2pt + rgb("#718096")),
  inset: (left: 10pt, y: 5pt),
  above: 0.55em,
  below: 0.55em,
)[
  #text(size: 9pt, weight: "bold", fill: theme-color-dark)[#title]
  #h(0.5em)
  #body
]
