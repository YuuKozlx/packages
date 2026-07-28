#import "@preview/yuuko-report:0.2.0": appendix, chart-grid-3
#import "../../components/widgets.typ": demo-panel

#appendix[
  = 布局速查

  #chart-grid-3((
    demo-panel([区域 A], [内容], height: 3cm),
    demo-panel([区域 B], [内容], height: 3cm),
    demo-panel([区域 C], [内容], height: 3cm),
  ))
]
