#import "../../lib.typ": *
#import "../_shared.typ": demo-bars

#show: report.with(
  title: [基础报告示例],
  subtitle: [章节、正文与图表的基本组合],
  authors: ("Yuuko",),
  org: [示例组织],
  version: "0.2.0",
  lang: "zh",
  orientation: "portrait",
  cover: true,
  toc: true,
)

= 第一章

这是一段中性示例文字，用于展示标题层级、正文宽度和段落间距。

== 内容概览

#demo-bars([示例图表], (35, 58, 46, 72, 64, 83, 55))

= 第二章

本章用于展示较长文档中的连续章节结构。
