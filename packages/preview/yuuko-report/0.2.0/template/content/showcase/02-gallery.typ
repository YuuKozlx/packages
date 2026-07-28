#import "@preview/yuuko-report:0.2.0": visual-grid-page
#import "../../data/sample.typ": series-a, series-b
#import "../../components/widgets.typ": demo-bars, demo-panel

#visual-grid-page(
  [并列内容],
  (
    demo-bars([内容 A], series-a, height: 5cm),
    demo-panel([内容 B], [图像或表格区域], height: 5cm),
    demo-bars([内容 C], series-b, color: rgb("#5b8c85"), height: 5cm),
  ),
  subtitle: [宽页面适合并列图像、图表和简短说明。],
  takeaway: [这里可以放置一句简短总结。],
)
