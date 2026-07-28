#import "@preview/yuuko-report:0.2.0": chart-card, chart-grid-4, theme-color-dark

#let _tone-color(tone) = if tone == "green" {
  rgb("#276749")
} else if tone == "amber" {
  rgb("#975a16")
} else if tone == "red" {
  rgb("#c53030")
} else {
  theme-color-dark
}

#let metric-card(item) = chart-card(title: item.label)[
  #align(center)[
    #text(size: 22pt, weight: "bold", fill: _tone-color(item.tone))[#item.value]
    #v(3pt)
    #text(size: 8.5pt, fill: gray.darken(10%))[#item.detail]
  ]
]

#let metric-strip(items) = chart-grid-4(items.map(metric-card))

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

#let demo-panel(title, label, height: 4.5cm) = chart-card(title: title)[
  #block(width: 100%, height: height, fill: rgb("#e8f1fb"), radius: 4pt)[
    #align(center + horizon)[#text(fill: rgb("#486581"))[#label]]
  ]
]
