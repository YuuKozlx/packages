// ============================================================
// Public book and report profiles with portrait and landscape orientations.
//
// Use book for chapter-oriented electronic books and report for continuous
// reports or papers. The legacy conf function remains for compatibility.
// ============================================================

#import "book.typ" as base

// 重新导出原模板的公共颜色、字体和组件，保持使用方式一致。
#let theme-color = base.theme-color
#let theme-color-dark = base.theme-color-dark
#let heading-color = base.heading-color
#let bg-soft = base.bg-soft
#let border-soft = base.border-soft
#let font-main = base.font-main
#let font-serif = base.font-serif
#let font-sans = base.font-sans
#let font-heading = base.font-heading
#let font-mono = base.font-mono
#let font-kai = base.font-kai
#let body-tracking = base.body-tracking
#let heading-tracking = base.heading-tracking
#let code-tracking = base.code-tracking
#let body-leading = base.body-leading
#let heading-leading = base.heading-leading
#let toc-leading = base.toc-leading
#let toc-entry-spacing = base.toc-entry-spacing

#let callout = base.callout
#let note = base.note
#let tip = base.tip
#let warning = base.warning
#let bug = base.bug
#let danger = base.danger
#let divider = base.divider
#let changelog-table = base.changelog-table
#let appendix = base.appendix

#let stepcolor = base.stepcolor
#let stepbox = base.stepbox
#let flowarrow = base.flowarrow
#let loopwrap = base.loopwrap

// 页面参数集中放在这里，后续可按展示密度继续调整。
#let landscape-paper = "a4"
#let landscape-margin = (
  top: 2.2cm,
  bottom: 1.9cm,
  left: 1.8cm,
  right: 1.8cm,
)

// 与原模板 conf() 保持同一调用接口。
#let conf(
  title: "文档标题",
  subtitle: none,
  authors: (),
  org: none,
  date: datetime.today(),
  version: none,
  status: none,
  doc-type: "report",
  lang: "zh",
  cover: true,
  toc: true,
  toc-depth: 3,
  logo: none,
  changelog: none,
  orientation: "landscape",
  font-size: 10.5pt,
  body-font: font-main,
  heading-font: font-heading,
  code-font: font-mono,
  quote-font: font-kai,
  body-tracking: body-tracking,
  heading-tracking: heading-tracking,
  code-tracking: code-tracking,
  leading: body-leading,
  heading-leading: heading-leading,
  toc-leading: toc-leading,
  toc-entry-spacing: toc-entry-spacing,
  paragraph-spacing: 0.45em,
  first-line-indent: 1.5em,
  body,
) = {
  if orientation == "portrait" {
    // 纵向模式直接使用原模板，保持其页面参数不变。
    base.conf(
      title: title,
      subtitle: subtitle,
      authors: authors,
      org: org,
      date: date,
      version: version,
      status: status,
      doc-type: doc-type,
      lang: lang,
      cover: cover,
      toc: toc,
      toc-depth: toc-depth,
      logo: logo,
      changelog: changelog,
      font-size: font-size,
      body-font: body-font,
      heading-font: heading-font,
      code-font: code-font,
      quote-font: quote-font,
      body-tracking: body-tracking,
      heading-tracking: heading-tracking,
      code-tracking: code-tracking,
      leading: leading,
      heading-leading: heading-leading,
      toc-leading: toc-leading,
      toc-entry-spacing: toc-entry-spacing,
      paragraph-spacing: paragraph-spacing,
      first-line-indent: first-line-indent,
      body,
    )
  } else if orientation == "landscape" {
    // 先设置横向页面，使封面和目录也采用横向布局。
    set page(
      paper: landscape-paper,
      flipped: true,
      margin: landscape-margin,
    )

    base.conf(
      title: title,
      subtitle: subtitle,
      authors: authors,
      org: org,
      date: date,
      version: version,
      status: status,
      doc-type: doc-type,
      lang: lang,
      cover: cover,
      toc: toc,
      toc-depth: toc-depth,
      logo: logo,
      changelog: changelog,
      font-size: font-size,
      body-font: body-font,
      heading-font: heading-font,
      code-font: code-font,
      quote-font: quote-font,
      body-tracking: body-tracking,
      heading-tracking: heading-tracking,
      code-tracking: code-tracking,
      leading: leading,
      heading-leading: heading-leading,
      toc-leading: toc-leading,
      toc-entry-spacing: toc-entry-spacing,
      paragraph-spacing: paragraph-spacing,
      first-line-indent: first-line-indent,
      {
        // 原模板会在正文开始前恢复 A4 纵向；在这里再次切换为横向。
        // 未重新指定页眉、页脚和页码，因此会完整保留原模板设置。
        set page(
          paper: landscape-paper,
          flipped: true,
          margin: landscape-margin,
        )
        body
      },
    )
  } else {
    panic("orientation must be either \"portrait\" or \"landscape\"")
  }
}

// Electronic book profile. Chapters start on a new page, while pagination
// remains single-sided and continuous.
#let book(
  title: "书籍标题",
  subtitle: none,
  authors: (),
  org: none,
  date: datetime.today(),
  version: none,
  status: none,
  lang: "zh",
  cover: true,
  toc: true,
  toc-depth: 3,
  logo: none,
  changelog: none,
  orientation: "portrait",
  font-size: 10.5pt,
  body-font: font-main,
  heading-font: font-heading,
  code-font: font-mono,
  quote-font: font-kai,
  body-tracking: body-tracking,
  heading-tracking: heading-tracking,
  code-tracking: code-tracking,
  leading: body-leading,
  heading-leading: heading-leading,
  toc-leading: toc-leading,
  toc-entry-spacing: toc-entry-spacing,
  paragraph-spacing: 0.45em,
  first-line-indent: 1.5em,
  body,
) = conf(
  title: title,
  subtitle: subtitle,
  authors: authors,
  org: org,
  date: date,
  version: version,
  status: status,
  doc-type: "book",
  lang: lang,
  cover: cover,
  toc: toc,
  toc-depth: toc-depth,
  logo: logo,
  changelog: changelog,
  orientation: orientation,
  font-size: font-size,
  body-font: body-font,
  heading-font: heading-font,
  code-font: code-font,
  quote-font: quote-font,
  body-tracking: body-tracking,
  heading-tracking: heading-tracking,
  code-tracking: code-tracking,
  leading: leading,
  heading-leading: heading-leading,
  toc-leading: toc-leading,
  toc-entry-spacing: toc-entry-spacing,
  paragraph-spacing: paragraph-spacing,
  first-line-indent: first-line-indent,
  body,
)

// Report/paper profile. Sections flow continuously and use a denser,
// non-indented paragraph rhythm by default.
#let report(
  title: "报告标题",
  subtitle: none,
  authors: (),
  org: none,
  date: datetime.today(),
  version: none,
  status: none,
  lang: "zh",
  cover: true,
  toc: true,
  toc-depth: 3,
  logo: none,
  changelog: none,
  orientation: "portrait",
  font-size: 10.5pt,
  body-font: font-main,
  heading-font: font-heading,
  code-font: font-mono,
  quote-font: font-kai,
  body-tracking: body-tracking,
  heading-tracking: heading-tracking,
  code-tracking: code-tracking,
  leading: body-leading,
  heading-leading: heading-leading,
  toc-leading: toc-leading,
  toc-entry-spacing: toc-entry-spacing,
  paragraph-spacing: 0.65em,
  first-line-indent: 0pt,
  body,
) = conf(
  title: title,
  subtitle: subtitle,
  authors: authors,
  org: org,
  date: date,
  version: version,
  status: status,
  doc-type: "report",
  lang: lang,
  cover: cover,
  toc: toc,
  toc-depth: toc-depth,
  logo: logo,
  changelog: changelog,
  orientation: orientation,
  font-size: font-size,
  body-font: body-font,
  heading-font: heading-font,
  code-font: code-font,
  quote-font: quote-font,
  body-tracking: body-tracking,
  heading-tracking: heading-tracking,
  code-tracking: code-tracking,
  leading: leading,
  heading-leading: heading-leading,
  toc-leading: toc-leading,
  toc-entry-spacing: toc-entry-spacing,
  paragraph-spacing: paragraph-spacing,
  first-line-indent: first-line-indent,
  body,
)
