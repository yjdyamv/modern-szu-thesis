#import "form-style.typ": a4-doc, place-center, place-text, form-cell
#import "../utils/style.typ": 字体, 字号

#show: a4-doc

#set text(font: 字体.黑体, size: 字号.小四)
#set par(leading: 3.6pt, spacing: 0pt, justify: false)

// 第一页
#place-center(79.7pt, [深圳大学本科毕业论文（设计）开题报告], font: 字体.黑体, size: 字号.三号)

#place(top + left, dx: 84.4pt, dy: 103.4pt, grid(
  columns: (84.2pt, 84pt, 36pt, 48pt, 33pt, 35.4pt, 99.9pt),
  rows: (22.7pt, 24.6pt, 22.7pt, 218.9pt, 312.4pt),
  stroke: 0.5pt + black,
  // 题目
  form-cell([题　　目], align: left + horizon, inset: (left: 5.6pt, right: 0pt, top: 0pt, bottom: 0pt)),
  form-cell("", colspan: 6),
  // 学生姓名、学号、专业
  form-cell([学生姓名], align: left + horizon, inset: (left: 7.6pt, right: 0pt, top: 0pt, bottom: 0pt)),
  form-cell(""),
  form-cell([学号], align: left + horizon, inset: (left: 5.4pt, right: 0pt, top: 0pt, bottom: 0pt)),
  form-cell("", colspan: 2),
  form-cell([专业], align: left + horizon, inset: (left: 5.4pt, right: 0pt, top: 0pt, bottom: 0pt)),
  form-cell(""),
  // 学院、指导教师
  form-cell([学　　院], align: left + horizon, inset: (left: 5.6pt, right: 0pt, top: 0pt, bottom: 0pt)),
  form-cell(""),
  form-cell([指导教师], colspan: 2),
  form-cell("", colspan: 3),
  // 评语区
  form-cell(
    block(width: 100%, height: 218.9pt, {
      place-text(5.6pt, 2.1pt, [本选题的意义及国内外发展状况：], font: 字体.黑体)
    }),
    colspan: 7,
    align: left + top,
  ),
  form-cell(
    block(width: 100%, height: 312.4pt, {
      place-text(5.6pt, 2.1pt, [研究内容：], font: 字体.黑体)
    }),
    colspan: 7,
    align: left + top,
  ),
))

// 第二页
#pagebreak()

#place(top + left, dx: 84.4pt, dy: 72.2pt, grid(
  columns: (420.5pt,),
  rows: (156.5pt, 187.7pt, 62.9pt, 234.5pt),
  stroke: 0.5pt + black,
  form-cell(
    block(width: 100%, height: 156.5pt, {
      place-text(5.6pt, 2.1pt, [研究方法、手段及步骤：], font: 字体.黑体)
    }),
    align: left + top,
  ),
  form-cell(
    block(width: 100%, height: 187.7pt, {
      place-text(5.6pt, 2.1pt, [参考文献：], font: 字体.黑体)
    }),
    align: left + top,
  ),
  form-cell(
    block(width: 100%, height: 62.9pt, {
      place-text(5.6pt, 2.1pt, [学生签名：], font: 字体.黑体, size: 字号.小四)
      place-text(301pt, 48.9pt, [年], font: 字体.宋体, size: 字号.小四)
      place-text(337pt, 48.9pt, [月], font: 字体.宋体, size: 字号.小四)
      place-text(379pt, 48.9pt, [日], font: 字体.宋体, size: 字号.小四)
    }),
    align: left + top,
  ),
  form-cell(
    block(width: 100%, height: 234.5pt, {
      place-text(5.6pt, 2.1pt, [指导教师意见：], font: 字体.黑体, size: 字号.小四)
      place-text(275.6pt, 111.3pt, [签名：], font: 字体.宋体, size: 字号.小四)
      place-text(5.6pt, 126.9pt, [院系领导意见：], font: 字体.黑体, size: 字号.小四)
      place-text(274pt, 204.9pt, [签名：], font: 字体.宋体, size: 字号.小四)
      place-text(305.6pt, 220.5pt, [年], font: 字体.宋体, size: 字号.小四)
      place-text(341.6pt, 220.5pt, [月], font: 字体.宋体, size: 字号.小四)
      place-text(383.6pt, 220.5pt, [日], font: 字体.宋体, size: 字号.小四)
    }),
    align: left + top,
  ),
))
