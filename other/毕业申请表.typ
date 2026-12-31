#import "form-style.typ": a4-doc, place-text, form-cell, vertical-text
#import "../utils/style.typ": 字体, 字号
#import "../utils/custom-cuti.typ": fakebold

#show: a4-doc

#set text(font: 字体.宋体, size: 字号.小四)
#set par(leading: 3.6pt, spacing: 0pt, justify: false)

// 标题
#place(top + left, dx: 0pt, dy: 67pt, block(width: 100%, align(center,
  fakebold(text(font: 字体.宋体, size: 字号.二号)[深圳大学学生毕业申请表])
)))

// 表头上方信息
#place-text(72pt, 126.5pt, [申请人：])
#place-text(348pt, 126.5pt, [填表日期：])
#place-text(432pt, 126.5pt, [年])
#place-text(462pt, 126.5pt, [月])
#place-text(492pt, 126.5pt, [日])

#place(top + left, dx: 63pt, dy: 140.5pt, grid(
  columns: (27pt, 27pt, 90pt, 45pt, 54pt, 45pt, 36pt, 72pt, 72pt),
  rows: (31.7pt, 31.7pt, 177.9pt, 179.9pt, 137.9pt),
  stroke: 0.5pt + black,
  // 第一行
  form-cell(move(dy: -0.8pt, text(tracking: 6pt)[学号]), colspan: 2),
  form-cell(""),
  form-cell(move(dy: -0.8pt, text(tracking: 6pt)[姓名])),
  form-cell(""),
  form-cell(move(dy: -0.8pt, text(tracking: 6pt)[性别])),
  form-cell(""),
  form-cell(move(dy: -0.8pt, [出生年月日])),
  form-cell(""),
  // 第二行
  form-cell(move(dy: -0.8pt, text(tracking: 6pt)[学院]), colspan: 2),
  form-cell(""),
  form-cell(move(dy: -0.8pt, text(tracking: 6pt)[专业])),
  form-cell("", colspan: 3),
  form-cell(move(dy: -0.8pt, [入学年月])),
  form-cell(""),
  // 学院意见
  form-cell(
    block(width: 100%, height: 177.9pt, {
      place(top + left, dx: 5.4pt, dy: 33.3pt, vertical-text("学院意见"))
    }),
  ),
  form-cell(
    block(width: 100%, height: 177.9pt, {
      place-text(95.4pt, 158.1pt, [签名：])
      place-text(209.4pt, 158.1pt, [（公章）])
      place-text(305.4pt, 158.1pt, [年])
      place-text(335.4pt, 158.1pt, [月])
      place-text(365.4pt, 158.1pt, [日])
    }),
    colspan: 8,
  ),
  // 教务部意见
  form-cell(
    block(width: 100%, height: 179.9pt, {
      place(top + left, dx: 5.4pt, dy: 17.7pt, vertical-text("教务部意见"))
    }),
  ),
  form-cell(
    block(width: 100%, height: 179.9pt, {
      place-text(95.4pt, 158.1pt, [签名：])
      place-text(209.4pt, 158.1pt, [（公章）])
      place-text(305.4pt, 158.1pt, [年])
      place-text(335.4pt, 158.1pt, [月])
      place-text(365.4pt, 158.1pt, [日])
    }),
    colspan: 8,
  ),
  // 备注
  form-cell(
    block(width: 100%, height: 137.9pt, {
      place(top + left, dx: 5.4pt, dy: 33.3pt, vertical-text("备注"))
    }),
  ),
  form-cell("", colspan: 8),
))
