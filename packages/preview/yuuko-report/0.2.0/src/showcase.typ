// Wide visual-document helpers.
// This is not a presentation engine: it produces paginated PDFs whose pages
// prioritize charts, images, comparisons, and short conclusions.

#import "book.typ" as base
#import "grids.typ": chart-grid

#let showcase-conf(
  title: "Wide Document",
  authors: (),
  lang: "en",
  canvas: "a4-landscape",
  font: base.font-main,
  font-size: 12pt,
  tracking: base.body-tracking,
  leading: base.body-leading,
  body,
) = {
  set document(
    title: title,
    author: authors.map(author => if type(author) == array { author.at(0) } else { author }),
  )

  let render = {
    set text(font: font, lang: lang, size: font-size, tracking: tracking)
    set par(justify: false, leading: leading)
    set page(
      margin: (top: 1.35cm, bottom: 1.15cm, left: 1.45cm, right: 1.45cm),
      header: none,
      numbering: "1",
      number-align: right,
    )
    body
  }

  if canvas == "16:9" {
    set page(width: 13.333in, height: 7.5in)
    render
  } else if canvas == "a4-landscape" {
    set page(paper: "a4", flipped: true)
    render
  } else {
    panic("canvas must be either \"a4-landscape\" or \"16:9\"")
  }
}

#let visual-page(
  title: none,
  eyebrow: none,
  subtitle: none,
  footer: none,
  body,
) = {
  pagebreak(weak: true)
  block(width: 100%, height: 100%)[
    #if eyebrow != none {
      text(size: 8pt, weight: "bold", tracking: 0.8pt, fill: base.theme-color, upper(eyebrow))
      v(4pt)
    }
    #if title != none {
      set par(leading: base.heading-leading)
      text(font: base.font-heading, size: 21pt, weight: "bold", fill: base.heading-color, title)
    }
    #if subtitle != none {
      v(3pt)
      text(size: 9.5pt, fill: rgb("#667085"), subtitle)
    }
    #if title != none or subtitle != none {
      v(10pt)
      line(length: 100%, stroke: 0.6pt + base.border-soft)
      v(12pt)
    }
    #body
    #v(1fr)
    #if footer != none {
      v(6pt)
      text(size: 7.5pt, fill: rgb("#98a2b3"), footer)
    }
  ]
}

#let visual-title-page(
  title,
  subtitle: none,
  author: none,
  label: [VISUAL REPORT],
) = visual-page()[
  #align(center + horizon)[
    #text(size: 8.5pt, weight: "bold", tracking: 1.2pt, fill: base.theme-color)[#label]
    #v(14pt)
    #block(width: 100%)[
      #set par(leading: base.heading-leading)
      #text(font: base.font-heading, size: 30pt, weight: "bold", fill: base.heading-color)[#title]
    ]
    #if subtitle != none {
      v(8pt)
      text(size: 13pt, fill: rgb("#667085"), subtitle)
    }
    #if author != none {
      v(24pt)
      text(size: 9pt, fill: rgb("#98a2b3"), author)
    }
  ]
]

#let visual-grid-page(
  title,
  items,
  columns: 3,
  subtitle: none,
  takeaway: none,
) = visual-page(title: title, subtitle: subtitle)[
  #chart-grid(items, columns: columns, gutter: 12pt)
  #if takeaway != none {
    v(10pt)
    block(
      width: 100%,
      fill: base.theme-color.lighten(88%),
      stroke: (left: 3pt + base.theme-color),
      radius: 4pt,
      inset: (x: 10pt, y: 7pt),
    )[
      #text(font: base.font-heading, size: 9pt, weight: "bold", fill: base.heading-color)[#takeaway]
    ]
  }
]

#let visual-compare-page(
  title,
  left,
  right,
  left-label: [Before],
  right-label: [After],
  takeaway: none,
) = visual-page(title: title)[
  #grid(
    columns: (1fr, 1fr),
    gutter: 14pt,
    block[
      #text(size: 9pt, weight: "bold", fill: rgb("#667085"))[#left-label]
      #v(5pt)
      #left
    ],
    block[
      #text(size: 9pt, weight: "bold", fill: base.theme-color)[#right-label]
      #v(5pt)
      #right
    ],
  )
  #if takeaway != none {
    v(10pt)
    text(font: base.font-heading, size: 10pt, weight: "bold", fill: base.heading-color)[#takeaway]
  }
]
