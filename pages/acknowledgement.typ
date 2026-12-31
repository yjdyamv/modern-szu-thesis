// 致谢页
#import "../utils/custom-cuti.typ": *
#import "../utils/invisible-heading.typ": invisible-heading
#import "../utils/style.typ": 字体, 字号

#let acknowledgement(
  // documentclass 传入参数
  anonymous: false,
  twoside: false,
  doctype: "bachelor",
  // 其他参数
  title: auto,
  outlined: true,
  body,
) = {
  show: show-cn-fakebold
  let title = if title == auto {
    if doctype == "bachelor" { "致谢" } else { "致　谢" }
  } else {
    title
  }
  if (not anonymous) {
    pagebreak(weak: true, to: if twoside { "odd" })
    if doctype == "bachelor" {
      // 本科模板：标题小四号黑体加粗、左对齐，正文五号宋体
      [
        #show heading: it => {}
        #invisible-heading(level: 1, outlined: outlined, title)
        #block(
          above: 0pt,
          below: 8pt,
          text(font: 字体.黑体, size: 字号.小四, weight: "bold", title),
        )
      ]
      body
    } else {
      heading(level: 1, numbering: none, outlined: outlined, title)
      text()[#body]
    }
  }
}
