#import "../utils/datetime-display.typ": datetime-display
#import "../utils/style.typ": 字体, 字号
#import "../utils/custom-cuti.typ": *

// 本科生封面
#let bachelor-cover(
  // documentclass 传入的参数
  anonymous: false,
  twoside: false,
  fonts: (:),
  info: (:),
  // 其他参数
  stroke-width: 1pt,
  min-title-lines: 2,
  info-inset: (x: 0pt, bottom: 1pt),
  info-key-width: 96pt,
  info-key-font: "黑体",
  info-value-font: "楷体",
  column-gutter: 0pt,
  row-gutter: 14.2pt,
  anonymous-info-keys: (
    "grade",
    "student-id",
    "author",
    "supervisor",
    "supervisor-ii",
  ),
  bold-info-keys: (
    "title",
    "author",
    "major",
    "department",
    "student-id",
    "supervisor",
  ),
  bold-info-value: (
    "title",
    "author",
    "major",
    "department",
    "student-id",
    "supervisor",
  ),
  bold-level: "bold",
  datetime-display: datetime-display,
) = {
  // 1.  默认参数
  fonts = 字体 + fonts
  info = (
    (
      title: ("基于 Typst 的", "深圳大学学位论文"),
      grade: "20XX",
      student-id: "1234567890",
      author: "张三",
      department: "某学院",
      major: "某专业",
      supervisor: ("李四", "教授"),
      submit-date: datetime.today(),
    )
      + info
  )

  // 2.  对参数进行处理
  // 2.1 如果是字符串，则使用换行符将标题分隔为列表
  if type(info.title) == str {
    info.title = info.title.split("\n")
  }
  // 2.2 根据 min-title-lines 填充标题
  info.title = (
    info.title + range(min-title-lines - info.title.len()).map(it => "　")
  )
  // 2.3 处理提交日期
  if type(info.submit-date) == datetime {
    info.submit-date = datetime-display(info.submit-date)
  }

  // 3.  内置辅助函数
  let info-key(body, width: auto, stroke: none) = {
    if stroke == none {
      set align(left)
      rect(width: width, inset: info-inset, stroke: none, text(
        font: fonts.at(info-key-font, default: "黑体"),
        size: 字号.三号,
        body,
      ))
    } else {
      set align(left)
      //让stroke和右侧的value连接上，
      v(1pt)
      rect(
        width: width,
        inset: info-inset,
        stroke: (bottom: stroke-width + black),
        text(
          font: fonts.at(info-key-font, default: "黑体"),
          size: 字号.三号,
          body,
        ),
      )
    }
  }

  let info-value(key, body, width: 100%) = {
    set align(center)
    rect(
      width: width,
      inset: info-inset,
      stroke: (bottom: stroke-width + black),
      text(
        font: fonts.at(info-value-font, default: "宋体"),
        size: 字号.三号,
        weight: if (key in bold-info-keys) { bold-level } else { "regular" },
        bottom-edge: "descender",
        body,
      ),
    )
  }

  let info-long-value(key, body, width: 100%) = {
    info-value(
      key,
      if anonymous and (key in anonymous-info-keys) {
        "██████████"
      } else {
        if (key in bold-info-value) {
          text(show-cn-fakebold(body))
        } else {
          body
        }
      },
      width: width,
    )
  }

  let info-short-value(key, body) = {
    info-value(key, if anonymous and (key in anonymous-info-keys) {
      "█████"
    } else {
      body
    })
  }

  let field-row(key-cell, value-cell) = grid(
    columns: (auto, 1fr),
    column-gutter: column-gutter + 8pt,
    key-cell,
    value-cell,
  )

  let title-rows = ()
  for (i, title) in info.title.enumerate() {
    if i == 0 {
      title-rows.push(field-row(
        info-key("题目："),
        info-long-value("title", title),
      ))
    } else {
      // 标题后续行占用左侧信息栏空位，下划线横跨整个信息栏宽度
      title-rows.push(grid(
        columns: (1fr,),
        column-gutter: column-gutter,
        info-long-value("title", title),
      ))
    }
  }

  let info-rows = (
    field-row(info-key("姓名："), info-long-value("author", info.author)),
    field-row(info-key("专业："), info-long-value("major", info.major)),
    field-row(info-key("学院（部）："), info-long-value("department", info.department)),
    field-row(info-key("学号："), info-long-value("student-id", info.student-id)),
    field-row(info-key("指导教师："), info-long-value("supervisor", info.supervisor.at(0))),
    field-row(info-key("职称："), info-long-value("supervisor", info.supervisor.at(1))),
  )

  // 4.  正式渲染

  pagebreak(weak: true, to: if twoside { "odd" })

  // 居中对齐
  set align(center)

  // 匿名化处理去掉封面标识
  if anonymous {
    v(52pt)
  } else {
    v(20pt)
    v(22pt)
    // 封面图标
    pad(image("../assets/vi/szu.svg", width: 200pt), left: 0.4cm)
    v(-9pt)
  }

  // 将中文之间的空格间隙从 0.25 em 调整到 0.5 em
  text(
    size: 字号.小一,
    font: fonts.黑体,
    spacing: 200%,
  )[本 科 毕 业 论 文（设计）]

  if anonymous {
    v(155pt)
  } else {
    v(77.2pt)
  }

  align(left, pad(left: 64pt, block(width: 272pt, align(left, stack(
    dir: ttb,
    spacing: row-gutter,
    ..title-rows,
    ..info-rows,
  )))))

  // 将提交时间至于页底
  v(1fr)
  set text(
    size: 16pt,
    font: 字体.宋体,
    top-edge: "ascender",
    bottom-edge: "descender",
  )
  pad(bottom: 61pt, info.submit-date)
}

