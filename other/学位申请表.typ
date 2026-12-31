#import "form-style.typ": a4-doc, place-text, form-cell, vertical-text, split-vertical
#import "../utils/style.typ": 字体, 字号
#import "../utils/custom-cuti.typ": fakebold

#show: a4-doc

#set text(font: 字体.宋体, size: 字号.小四)
#set par(leading: 5.3pt, spacing: 0pt, justify: false)

// 标题
#place(top + left, dx: 0pt, dy: 59.2pt, block(width: 100%, align(center,
  fakebold(text(font: 字体.宋体, size: 字号.二号)[深圳大学学士学位申请表])
)))

// 表头上方信息
#place-text(81pt, 118.7pt, [申请人：])
#place-text(351pt, 117pt, [填表日期:])
#place-text(432.4pt, 118.7pt, [年])
#place-text(462.4pt, 118.7pt, [月])
#place-text(492.4pt, 118.7pt, [日])

#place(top + left, dx: 72pt, dy: 132.7pt, grid(
  columns: (36pt, 9pt, 18pt, 36pt, 27pt, 54pt, 27pt, 27pt, 27pt, 9pt, 36pt, 27pt, 54pt, 63pt),
  rows: (31.7pt, 31.7pt, 29.9pt, 45.2pt, 188.1pt, 186.9pt, 84.8pt),
  stroke: 0.5pt + black,
  // 第一行
  form-cell(move(dy: -0.8pt, text(tracking: 6pt)[学号]), colspan: 2),
  form-cell("", colspan: 3),
  form-cell(move(dy: -0.8pt, text(tracking: 6pt)[姓名])),
  form-cell("", colspan: 3),
  form-cell(move(dy: -0.8pt, text(tracking: 6pt)[性别]), colspan: 2),
  form-cell(""),
  form-cell(move(dy: -0.8pt, [#text(tracking: 6pt)[出生] \ 年月日]), align: left + horizon, inset: (left: 12pt, right: 0pt, top: 0pt, bottom: 0pt)),
  form-cell(""),
  // 第二行
  form-cell(move(dy: -0.8pt, text(tracking: 6pt)[学院]), colspan: 2),
  form-cell("", colspan: 4),
  form-cell(move(dy: -0.8pt, text(tracking: 6pt)[主修 \ 专业]), colspan: 2),
  form-cell("", colspan: 6),
  // 申请学位类别
  form-cell(move(dy: -0.8pt, [申请学位类别]), colspan: 4),
  form-cell("", colspan: 10),
  // 毕业论文题目、成绩
  form-cell(move(dy: -0.8pt, [毕业论文 \ #text(tracking: 6pt)[题目]]), colspan: 3),
  form-cell("", colspan: 4),
  form-cell(move(dy: -0.8pt, [毕业论文 \ #text(tracking: 6pt)[成绩]]), colspan: 3),
  form-cell("", colspan: 4),
  // 学院学位分委员会意见
  form-cell(
    block(width: 100%, height: 188.1pt, {
      place(top + left, dx: 5.4pt, dy: 33.3pt, {
        set text(tracking: 1.2pt)
        set par(leading: 5.3pt, spacing: 0pt)
        split-vertical("学院学位评定分委员会意见")
      })
    }),
  ),
  form-cell(
    block(width: 100%, height: 188.1pt, {
      place-text(71.4pt, 158.1pt, [签名：])
      place-text(215.4pt, 158.1pt, [（公章）])
      place-text(317.4pt, 158.1pt, [年])
      place-text(353.4pt, 158.1pt, [月])
      place-text(389.4pt, 158.1pt, [日])
    }),
    colspan: 13,
  ),
  // 校学位评定委员会意见
  form-cell(
    block(width: 100%, height: 186.9pt, {
      place(top + left, dx: 5.4pt, dy: 48.8pt, {
        set text(tracking: 1.2pt)
        set par(leading: 5.3pt, spacing: 0pt)
        split-vertical("校学位评定委员会意见")
      })
    }),
  ),
  form-cell(
    block(width: 100%, height: 186.9pt, {
      place-text(77.4pt, 158pt, [签名：])
      place-text(216.2pt, 158pt, [（公章）])
      place-text(324.6pt, 158pt, [年])
      place-text(360.6pt, 158pt, [月])
      place-text(396.6pt, 158pt, [日])
    }),
    colspan: 13,
  ),
  // 备注
  form-cell(
    block(width: 100%, height: 84.8pt, {
      place(top + left, dx: 12pt, dy: 28.7pt, vertical-text("备注"))
    }),
  ),
  form-cell("", colspan: 13),
))
