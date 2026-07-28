#import "@preview/yuuko-report:0.2.0": visual-page

#visual-page(title: [总结], eyebrow: [Summary])[
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 14pt,
    ..([内容一], [内容二], [内容三]).enumerate().map(pair => block(
      height: 5.8cm,
      fill: rgb("#f8fafc"),
      stroke: 0.7pt + rgb("#d8dde3"),
      radius: 6pt,
      inset: 16pt,
    )[
      #text(size: 24pt, weight: "bold", fill: rgb("#2b6cb0"))[#numbering("01", pair.at(0) + 1)]
      #v(18pt)
      #text(size: 13pt, weight: "bold")[#pair.at(1)]
    ]),
  )
]
