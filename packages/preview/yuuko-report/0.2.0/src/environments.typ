// Reusable code environments.
#import "theme.typ": heading-color, border-soft, font-mono, font-heading

#let code-panel(
  title: none,
  filename: none,
  caption: none,
  body,
) = block(
  width: 100%,
  stroke: 0.7pt + border-soft,
  radius: 5pt,
  inset: 0pt,
  breakable: true,
  above: 0.9em,
  below: 0.9em,
)[
  #if title != none or filename != none {
    block(
      width: 100%,
      fill: rgb("#edf2f7"),
      inset: (x: 10pt, y: 7pt),
      radius: (top-left: 5pt, top-right: 5pt),
    )[
      #grid(
        columns: (1fr, auto),
        gutter: 10pt,
        align: horizon,
        if title != none {
          text(font: font-heading, size: 9pt, weight: "bold", fill: heading-color, title)
        } else { [] },
        if filename != none {
          text(size: 8pt, font: font-mono, fill: gray.darken(10%), filename)
        } else { [] },
      )
    ]
  }
  #block(width: 100%, inset: (x: 10pt, y: 0pt))[#body]
  #if caption != none {
    block(
      width: 100%,
      inset: (x: 10pt, y: 7pt),
      stroke: (top: 0.5pt + border-soft),
    )[
      #text(size: 8pt, fill: gray.darken(15%))[#caption]
    ]
  }
]

#let code-example(
  source,
  result,
  source-title: [Source],
  result-title: [Result],
  ratio: (1fr, 1fr),
  gutter: 12pt,
) = grid(
  columns: ratio,
  gutter: gutter,
  align: top,
  code-panel(title: source-title, source),
  block(
    width: 100%,
    stroke: 0.7pt + border-soft,
    radius: 5pt,
    breakable: true,
  )[
    #block(
      width: 100%,
      fill: rgb("#edf2f7"),
      inset: (x: 10pt, y: 7pt),
      radius: (top-left: 5pt, top-right: 5pt),
    )[
      #text(font: font-heading, size: 9pt, weight: "bold", fill: heading-color)[#result-title]
    ]
    #block(width: 100%, inset: 12pt)[#result]
  ],
)
