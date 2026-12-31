#import "form-style.typ": a4-doc, place-text, place-center
#import "../utils/style.typ": 字体, 字号

#show: a4-doc

#set text(font: 字体.宋体, size: 字号.四号, top-edge: "ascender", bottom-edge: "descender")
#set par(leading: 0pt, spacing: 0pt)

// 标题
#place-center(144.7pt, [延期毕业申请], font: 字体.宋体, size: 字号.一号)

// 正文第一行
#place-text(223pt, 232.4pt, [学院])
#place-text(447pt, 232.4pt, [专业学生])
#place(line(start: (125pt, 246.6pt), end: (216pt, 246.6pt), stroke: 0.72pt))
#place(line(start: (260.2pt, 246.6pt), end: (439.2pt, 246.6pt), stroke: 0.72pt))

// 正文第二行
#place-text(96pt, 272.4pt, [（学号：])
#place-text(244pt, 272.4pt, [），因])
#place(line(start: (153pt, 286.5pt), end: (237pt, 286.5pt), stroke: 0.72pt))
#place(line(start: (286pt, 286.5pt), end: (505.3pt, 286.5pt), stroke: 0.72pt))

// 正文第三行
#place-text(90pt, 312.3pt, [原因申请延期])
#place-text(216pt, 312.3pt, [年毕业。])
#place(line(start: (180.9pt, 326.5pt), end: (209pt, 326.5pt), stroke: 0.72pt))

// 申请人签名及日期
#place-text(342pt, 372.2pt, [申请人：])
#place-text(384pt, 403.4pt, [年])
#place-text(412pt, 403.4pt, [月])
#place-text(440pt, 403.4pt, [日])

// 学院意见及日期
#place-text(342pt, 528.2pt, [学院意见（盖章）：])
#place-text(384pt, 559.4pt, [年])
#place-text(412pt, 559.4pt, [月])
#place-text(440pt, 559.4pt, [日])

// 底部说明
#place-text(90pt, 653pt, [注：此表适用于已向学校提出毕业申请的学生。])
