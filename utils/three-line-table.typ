// 三线表辅助函数：基于外部包 tablex 实现，正文中直接复用。
#import "@preview/tablex:0.0.9": tablex, hlinex
#import "style.typ": 字体, 字号

#let three-line-table(
  columns: auto,
  header: (),
  rows: (),
  align: center + horizon,
  inset: (left: 8pt, right: 8pt, top: 5pt, bottom: 5pt),
  top-bottom-stroke: 1.2pt,
  mid-stroke: 0.5pt,
) = {
  set text(font: 字体.宋体, size: 字号.小五)
  set par(first-line-indent: 0pt, justify: false, leading: 0.7em, spacing: 0pt)
  tablex(
    columns: columns,
    align: align,
    inset: inset,
    auto-vlines: false,
    auto-hlines: false,
    hlinex(stroke: top-bottom-stroke),
    ..header,
    hlinex(stroke: mid-stroke),
    ..rows.flatten(),
    hlinex(stroke: top-bottom-stroke),
  )
}
