#import "@preview/yuuko-report:0.2.0": chart-grid-2, chart-featured
#import "../../data/sample.typ": series-a, series-b
#import "../../components/widgets.typ": demo-bars, demo-panel

= 页面布局

== 等宽内容

#chart-grid-2((
  demo-bars([内容 A], series-a),
  demo-bars([内容 B], series-b, color: rgb("#5b8c85")),
))

== 主次内容

#chart-featured(
  demo-bars([主要内容], series-a, height: 7cm),
  demo-panel([辅助内容 A], [内容区域], height: 2.4cm),
  demo-panel([辅助内容 B], [内容区域], height: 2.4cm),
)
