#import "../lib.typ": chart-card

#let demo-bars(title, values, color: rgb("#2b6cb0"), height: 4.5cm) = chart-card(title: title)[
  #block(width: 100%, height: height)[
    #grid(
      columns: values.len(),
      gutter: 4pt,
      ..values.map(value => align(bottom, block(
        width: 100%,
        height: height * value / 100,
        fill: color,
        radius: (top-left: 2pt, top-right: 2pt),
      ))),
    )
  ]
]

#let demo-panel(title, label, height: 4.5cm, fill: rgb("#e8f1fb")) = chart-card(title: title)[
  #block(width: 100%, height: height, fill: fill, radius: 4pt)[
    #align(center + horizon)[#text(fill: rgb("#486581"))[#label]]
  ]
]
