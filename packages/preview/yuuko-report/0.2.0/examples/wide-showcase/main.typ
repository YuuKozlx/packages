#import "../../lib.typ": *
#import "../_shared.typ": demo-bars, demo-panel

#show: showcase.with(title: [宽页面展示示例], lang: "zh", canvas: "16:9")

#visual-title-page(
  [宽页面展示],
  subtitle: [图像优先、文字简洁的普通分页文档],
  author: [Yuuko],
  label: [WIDE DOCUMENT],
)

#visual-grid-page(
  [主要内容],
  (
    demo-bars([图表 A], (28, 48, 72, 64, 82, 58), height: 5cm),
    demo-panel([图像 B], [图像区域], height: 5cm),
    demo-bars([图表 C], (70, 52, 78, 45, 62), color: rgb("#5b8c85"), height: 5cm),
  ),
  subtitle: [一页只表达一个主要主题。],
  takeaway: [这里放置一句简短结论。],
)
