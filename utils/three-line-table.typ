// 三线表辅助函数：仅使用 Typst 内置 table 实现，不依赖外部库。
// 字体、字号和单元格间距由 mainmatter 中的 table.cell 样式与 table inset 自动控制。
#let three-line-table(
  columns: auto,
  header: (),
  rows: (),
  align: center + horizon,
  inset: none,
  top-bottom-stroke: 1.2pt,
  mid-stroke: 0.5pt,
) = {
  let inset-args = if inset == none { (:) } else { (inset: inset) }
  table(
    ..inset-args,
    columns: columns,
    align: align,
    stroke: none,
    table.hline(stroke: top-bottom-stroke),
    ..header,
    table.hline(stroke: mid-stroke),
    ..rows.flatten(),
    table.hline(stroke: top-bottom-stroke),
  )
}
