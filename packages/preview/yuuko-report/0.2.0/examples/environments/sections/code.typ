#import "../../../lib.typ": code-panel, code-example

= 多语言代码

== Typst

#code-panel(
  title: [Typst 文档],
  filename: [main.typ],
  caption: [Typst 代码使用 typ 语言标识。],
)[
  #raw(
    "#let title = [Hello, Typst!]\n#set text(size: 14pt)\n#align(center)[*#title*]",
    lang: "typ",
    block: true,
  )
]

== Python

#code-panel(
  title: [Python 函数],
  filename: [main.py],
)[
  #raw(
    "def fibonacci(n: int) -> list[int]:\n    values = [0, 1]\n    while len(values) < n:\n        values.append(values[-1] + values[-2])\n    return values[:n]\n\nprint(fibonacci(10))",
    lang: "python",
    block: true,
  )
]

== C++

#code-panel(
  title: [C++ 容器遍历],
  filename: [main.cpp],
)[
  #raw(
    "#include <iostream>\n#include <vector>\n\nint main() {\n    std::vector<int> values{1, 2, 3, 4};\n    for (const int value : values) {\n        std::cout << value << '\\n';\n    }\n    return 0;\n}",
    lang: "cpp",
    block: true,
  )
]

== Rust

#code-panel(
  title: [Rust 迭代器],
  filename: [main.rs],
)[
  #raw(
    "fn main() {\n    let values = [1, 2, 3, 4];\n    let squares: Vec<_> = values\n        .iter()\n        .map(|value| value * value)\n        .collect();\n    println!(\"{squares:?}\");\n}",
    lang: "rust",
    block: true,
  )
]

== JavaScript

#code-panel(
  title: [异步请求],
  filename: [main.js],
)[
  #raw(
    "async function loadItems() {\n  const response = await fetch(\"/api/items\");\n  if (!response.ok) throw new Error(\"Request failed\");\n  const items = await response.json();\n  return items.map(({ id, name }) => ({ id, name }));\n}",
    lang: "javascript",
    block: true,
  )
]

== 配置文件

#code-panel(
  title: [JSON],
  filename: [config.json],
)[
  #raw(
    "{\n  \"title\": \"Example\",\n  \"enabled\": true,\n  \"items\": [\"A\", \"B\", \"C\"]\n}",
    lang: "json",
    block: true,
  )
]

#code-panel(
  title: [TOML],
  filename: [config.toml],
)[
  #raw(
    "[document]\ntitle = \"Example\"\nauthors = [\"Author\"]\n\n[layout]\norientation = \"portrait\"\ntoc = true",
    lang: "toml",
    block: true,
  )
]

== 代码与结果

#code-example(
  raw("#rect(fill: blue.lighten(80%), radius: 4pt)[Example]", lang: "typ", block: true),
  rect(fill: blue.lighten(80%), inset: 10pt, radius: 4pt)[Example],
  source-title: [Typst 代码],
  result-title: [渲染结果],
)
