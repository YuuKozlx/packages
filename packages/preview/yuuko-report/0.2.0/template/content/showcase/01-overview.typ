#import "@preview/yuuko-report:0.2.0": visual-page
#import "../../data/sample.typ": metrics, series-a
#import "../../components/widgets.typ": metric-strip, demo-bars

#visual-page(title: [内容概览], eyebrow: [Overview], subtitle: [一页集中呈现主要信息。])[
  #metric-strip(metrics)
  #v(14pt)
  #demo-bars([主要内容], series-a, height: 4.8cm)
]
