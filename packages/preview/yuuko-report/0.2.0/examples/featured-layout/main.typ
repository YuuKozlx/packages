#import "../../lib.typ": *
#import "../_shared.typ": demo-bars, demo-panel

#set page(paper: "a4", flipped: true, margin: 18mm)

= 主次图布局

#chart-featured(
  demo-bars([主要内容], (25, 42, 68, 86, 72, 55, 78, 64), height: 9cm),
  demo-panel([辅助内容 A], [说明区域], height: 3.7cm),
  demo-panel([辅助内容 B], [补充区域], height: 3.7cm, fill: rgb("#edf4ee")),
)
