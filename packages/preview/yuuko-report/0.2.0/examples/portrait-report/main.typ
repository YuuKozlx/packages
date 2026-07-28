#import "../../lib.typ": *
#import "../_shared.typ": demo-bars, demo-panel

#show: report.with(
  title: [纵向文档示例],
  subtitle: [不使用封面的紧凑排版],
  authors: ("Yuuko",),
  lang: "zh",
  orientation: "portrait",
  cover: false,
  toc: false,
)

= 文档标题

本示例展示适合日常说明、总结和短报告的纵向页面。

#chart-grid-2((
  demo-bars([内容 A], (42, 66, 51, 78, 60), height: 4cm),
  demo-panel([内容 B], [图像或表格区域], height: 4cm),
))

== 小节标题

正文内容可以继续自然分页，不受宽页面样式影响。
