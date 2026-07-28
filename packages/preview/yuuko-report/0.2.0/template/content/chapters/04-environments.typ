#import "@preview/yuuko-report:0.2.0": code-panel, code-example

= 公式与代码

== 原生公式

公式直接使用 Typst 原生数学语法和自动编号：

$ a^2 + b^2 = c^2 $

说明文字作为普通正文放在公式前后即可。例如，$a$ 和 $b$ 表示直角边，$c$
表示斜边。

== 代码面板

#code-panel(
  title: [基础示例],
  filename: [main.typ],
  caption: [代码内容仍然使用 Typst 原生 raw 元素。],
)[
  #raw("#let value = 42\n#text[Value: #value]", lang: "typ", block: true)
]

== 代码与结果

#code-example(
  raw("#box(fill: blue.lighten(80%))[Example]", lang: "typ", block: true),
  box(fill: blue.lighten(80%), inset: 8pt, radius: 3pt)[Example],
  source-title: [代码],
  result-title: [结果],
)
