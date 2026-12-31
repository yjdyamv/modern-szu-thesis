// 注释页（可选，放在参考文献之后）
#import "../utils/custom-cuti.typ": *
#import "../utils/invisible-heading.typ": invisible-heading
#import "../utils/style.typ": 字体, 字号
#import "../utils/text-config.typ": bachelor-leading

#let render-note-enum(it) = {
  let out = none
  for (i, item) in it.children.enumerate() {
    let row = [#numbering("①", i + 1) #item.body]
    out = if out == none { row } else { out + parbreak() + row }
  }
  out
}

#let notes(
  // documentclass 传入参数
  doctype: "bachelor",
  // 其他参数
  title: "注释",
  outlined: true,
  body,
) = {
  show: show-cn-fakebold
  if doctype == "bachelor" {
    [
      #show heading: it => {}
      #invisible-heading(level: 1, outlined: outlined, title)
      // 标题：五号楷体加粗，左对齐
      #block(
        above: 9.2pt,
        below: 8.8pt,
        text(font: 字体.楷体, size: 字号.五号, weight: "bold", title),
      )
      // 内容：小五号楷体顶格；支持有序列表，自动编号为 ①②③…
      #set par(
        leading: 0.54em,
        spacing: 0.96em,
        first-line-indent: 0pt,
        justify: true,
      )
      #set text(
        font: 字体.楷体,
        size: 字号.小五,
        top-edge: "ascender",
        bottom-edge: "descender",
      )
      #show enum: render-note-enum
      #body
    ]
  } else {
    heading(level: 1, numbering: none, outlined: outlined, title)
    [
      #set par(first-line-indent: 0pt, justify: true)
      #set text(font: 字体.楷体, size: 字号.小五)
      #show enum: render-note-enum
      #body
    ]
  }
}
