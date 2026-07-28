# yuuko-report

A Typst package for structured books and reports, plus wide image-first
paginated documents. Both profiles share the same theme and layout helpers.

## Import

    #import "@preview/yuuko-report:0.2.0": *

For local development:

    #import "@local/yuuko-report:0.2.0": *

## Book profile

    #import "@preview/yuuko-report:0.2.0": book

    #show: book.with(
      title: [Book title],
      authors: ("Author",),
      orientation: "portrait",
      cover: true,
      toc: true,
    )

    = First chapter

    Document content.

The book profile starts each level-one chapter on a new page and uses indented
prose by default. Pagination remains single-sided and continuous: it does not
insert blank pages or use mirrored margins.

## Report profile

    #import "@preview/yuuko-report:0.2.0": report

    #show: report.with(
      title: [Report title],
      authors: ("Author",),
      orientation: "portrait",
      cover: false,
      toc: false,
    )

    = First section

    Report content.

The report profile lets level-one sections flow continuously and uses
non-indented paragraphs with slightly more paragraph spacing. Both book and
report default to a compact 10.5pt SimSun body with SimHei headings. Latin
letters and digits use Times New Roman, while code uses Consolas with DejaVu
Sans Mono as a fallback. Both profiles accept "portrait" or "landscape"
orientation. Font size, fonts, body-tracking,
heading-tracking, leading, paragraph spacing, and first-line indentation remain
configurable.

Body text uses 1.5-line spacing by default (`leading: 0.9em`). Multi-line
headings use a separate `heading-leading: 0.35em`, so body spacing changes do
not make titles feel crowded.

The table of contents has independent `toc-leading` and `toc-entry-spacing`
controls. The default table of contents uses a two-line rhythm
(`toc-leading: 1.3em`,
`toc-entry-spacing: 0.8em`). For a denser 1.5-line outline, use
`toc-leading: 0.9em` and `toc-entry-spacing: 0.55em`.

For example, use `body-tracking: -0.01em` for tighter Chinese prose or keep
`body-tracking: 0em` for the font's natural spacing. Code spacing is
controlled separately with `code-tracking`. The showcase profile exposes the
same document-wide control as `tracking`.

The older conf function remains available only as a compatibility entrypoint
for documents that still select their style with doc-type.

## Wide document profile

    #import "@preview/yuuko-report:0.2.0": (
      showcase,
      visual-title-page,
      visual-grid-page,
      chart-card,
    )

    #show: showcase.with(
      title: [Wide document],
      canvas: "a4-landscape",
    )

    #visual-title-page([Document title])

    #visual-grid-page(
      [Page title],
      (
        chart-card(title: [Content A])[...],
        chart-card(title: [Content B])[...],
        chart-card(title: [Content C])[...],
      ),
      takeaway: [Short summary.],
    )

Canvas accepts "a4-landscape" and "16:9". This produces an ordinary paginated
PDF, not a presentation engine. The older showcase-conf name remains available.

## Public layout helpers

- chart-card
- chart-grid, chart-grid-2, chart-grid-3, chart-grid-4
- chart-compare, chart-featured, chart-hero-row
- chart-with-notes
- visual-page, visual-title-page
- visual-grid-page, visual-compare-page

## Code environments

Formulas use Typst's native math syntax and numbering directly.

Use code-panel to add a title, filename, and caption around a normal Typst raw
code block:

    #code-panel(
      title: [Example],
      filename: [main.typ],
      caption: [Optional explanation.],
    )[
      raw("#let value = 42", lang: "typ", block: true)
    ]

The package also exports code-example for side-by-side source and result
layouts.

## Initialize a project

    typst init @preview/yuuko-report:0.2.0 my-document
    cd my-document
    typst compile main.typ
    typst compile showcase.typ

The initialized project contains main.typ for books/reports and showcase.typ
for wide image-first documents. Both use the same neutral project structure:

    template/
    ├── main.typ
    ├── showcase.typ
    ├── config.typ
    ├── showcase-config.typ
    ├── content/
    │   ├── frontmatter/
    │   ├── chapters/
    │   ├── showcase/
    │   └── backmatter/
    ├── data/
    └── components/

## Source structure

    src/
    ├── theme.typ
    ├── book.typ
    ├── report.typ
    ├── showcase.typ
    ├── grids.typ
    └── environments.typ

Root-level template.typ, template-landscape.typ, visual-pages.typ, and
chart-grids.typ are compatibility entrypoints for existing documents.

## Examples

- [Basic report](examples/basic-report/main.typ)
- [Portrait report](examples/portrait-report/main.typ)
- [Wide showcase](examples/wide-showcase/main.typ)
- [Equal-width grids](examples/equal-grids/main.typ)
- [Featured layout](examples/featured-layout/main.typ)
- [Information overview](examples/dashboard/main.typ)
- [Native formulas and code environments](examples/environments/main.typ)
- [Maxwell equations paper](examples/maxwell-paper/main.typ)

## License

The library source is licensed under MIT. Files copied by typst init from the
template directory are licensed under MIT-0.
