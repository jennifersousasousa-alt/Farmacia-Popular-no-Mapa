#let report-accent = rgb("#000000")

#let report-rhythms = (
  report: (paragraph-gap: 0.4em, leading: 0.95em, first-line-indent: none),
  longform: (paragraph-gap: 0.4em, leading: 0.95em, first-line-indent: none),
)

#let report-theme(
  title: none,
  author: none,
  rhythm: "report",
  body-size: 12pt,
  first-line-indent: none,
  paragraph-spacing: none,
  running-header: false,
  body,
) = {
  if title != none or author != none { set document(title: title, author: author) }
  let p = report-rhythms.at(rhythm)
  set page(paper: "a4", margin: (top: 3cm, left: 3cm, bottom: 2cm, right: 2cm), numbering: "1", header: none)
  set text(font: "Liberation Serif", size: body-size, lang: "pt", region: "BR")
  let spacing = if paragraph-spacing != none { paragraph-spacing } else { p.paragraph-gap }
  set par(justify: true, leading: p.leading, spacing: spacing, first-line-indent: 0pt)
  set heading(numbering: none)
  show heading: set text(font: "Liberation Serif", size: body-size, weight: "bold", fill: black)
  show heading: set block(above: 0.8em, below: 0.35em, sticky: true, breakable: false)
  show link: set text(fill: black)
  body
}
