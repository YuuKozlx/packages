#import "../../lib.typ": *
#import "../_shared.typ": demo-bars, demo-panel

#show: showcase.with(title: [信息总览示例], lang: "zh", canvas: "a4-landscape")

#visual-grid-page(
  [信息总览],
  (
    demo-bars([趋势], (30, 45, 38, 62, 74, 68, 86), height: 4.7cm),
    demo-panel([分布], [主要内容区域], height: 4.7cm),
    demo-bars([对比], (72, 55, 80, 48, 66), color: rgb("#5b8c85"), height: 4.7cm),
  ),
  subtitle: [用于演示一页内的信息组织方式。],
  takeaway: [页尾可放置一句简短总结。],
)
