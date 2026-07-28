#import "../../lib.typ": *
#import "../_shared.typ": demo-bars

#set page(paper: "a4", flipped: true, margin: 18mm)

= 等宽图表网格

#chart-grid-2((
  demo-bars([图表 A], (25, 48, 72, 55, 80)),
  demo-bars([图表 B], (68, 52, 40, 76, 62), color: rgb("#5b8c85")),
))

#v(12pt)

#chart-grid-3((
  demo-bars([图表 C], (35, 70, 50, 84), height: 3.5cm),
  demo-bars([图表 D], (62, 45, 78, 55), height: 3.5cm),
  demo-bars([图表 E], (48, 82, 60, 38), height: 3.5cm),
))
