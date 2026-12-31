#import "../utils/style.typ": 字体, 字号
#import "../utils/custom-cuti.typ": *

// 统一使用 A4 页面，不显示页眉、页脚和页码。
#let a4-doc(body) = {
  set page(
    paper: "a4",
    margin: 0pt,
    header: none,
    footer: none,
    numbering: none,
  )
  body
}

// 在页面指定坐标放置文字（坐标按 PDF 版面设计）。
#let place-text(x, y, body, font: 字体.宋体, size: 字号.小四) = place(
  top + left,
  dx: x,
  dy: y,
  text(font: font, size: size, top-edge: "ascender", bottom-edge: "descender", body),
)

// 在页面指定高度水平居中放置标题。
#let place-center(y, body, font: 字体.宋体, size: 字号.小四) = place(
  top + left,
  dx: 0pt,
  dy: y,
  block(width: 100%, align(center, text(font: font, size: size, top-edge: "ascender", bottom-edge: "descender", body))),
)

// 表格单元格。
#let form-cell(
  body,
  colspan: 1,
  rowspan: 1,
  align: center + horizon,
  inset: 0pt,
) = grid.cell(
  colspan: colspan,
  rowspan: rowspan,
  align: align,
  inset: inset,
  body,
)

// 单列竖排文字，字间距由 step 控制。
#let vertical-text(s, size: 字号.小四, step: 31.2pt) = {
  set text(size: size)
  set par(leading: step - 10.3pt, spacing: 0pt, justify: false)
  s.clusters().join(linebreak())
}

// 双列竖排：把字符串均分为两列，按从右列到左列的顺序排列。
#let split-vertical(s) = {
  let chars = s.clusters()
  let half = int(chars.len() / 2)
  chars
    .slice(half)
    .zip(chars.slice(0, half))
    .map(pair => pair.join())
    .join(linebreak())
}
